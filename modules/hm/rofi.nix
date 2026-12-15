{config, lib, ...}: {
  programs.rofi = {
    enable = true;
    settings = {
      font = "JetBrainsMono Nerd Font 12";
      terminal = "kitty";
    };

    theme = let
      m = config.lib.formats.rasi.mkLiteral;
    in {
      "*" = {
        bg0 = m "#1e1e2eF2";
        bg1 = m "#313244";
        bg2 = m "#45475aF2";
        fg0 = m "#cdd6f4";
        fg1 = m "#a6adc8";
        accent = m "#89b4fa";
        urgent = m "#f38ba8";

        background-color = m "transparent";
        text-color = m "@fg0";
        border-color = m "@accent";
      };

      "window" = {
        background-color = m "@bg0";
        border = m "2px";
        border-color = m "@accent";
        border-radius = m "12px";
        width = m "500px";
        padding = m "12px";
      };

      "mainbox" = {
        background-color = m "transparent";
        spacing = m "8px";
      };

      "inputbar" = {
        background-color = m "@bg1";
        border-radius = m "8px";
        padding = m "8px 12px";
        spacing = m "0";
        children = map m ["prompt" "entry"];
      };

      "prompt" = {
        background-color = m "transparent";
        text-color = m "@accent";
        padding = m "0 6px 0 0";
      };

      "entry" = {
        background-color = m "transparent";
        text-color = m "@fg0";
        placeholder-color = m "@fg1";
        placeholder = "Search...";
      };

      "listview" = {
        background-color = m "transparent";
        lines = 8;
        spacing = m "4px";
      };

      "element" = {
        background-color = m "transparent";
        border-radius = m "8px";
        padding = m "8px 12px";
      };

      "element selected" = {
        background-color = m "@bg2";
        text-color = m "@fg0";
      };

      "element-icon" = {
        size = m "24px";
        padding = m "0 8px 0 0";
      };

      "element-text" = {
        background-color = m "transparent";
        text-color = m "inherit";
      };
    };
  };
}
