{
  enable,
  config,
  pkgs,
  x,
}:

{
  programs.alacritty = {
    inherit enable;
    settings = {
      env = {
        TERM = "xterm-256color";
      };
      window = {
        padding = {
          x = 30;
          y = 20;
        };
        dimensions = {
          columns = 80;
          lines = 24;
        };
        dynamic_padding = true;
        decorations = "None";
      };
      font = {
        size = 9;
        normal = {
          family = x.fontNameerm;
          style = "Regular";
        };
        bold = {
          family = x.fontNameerm;
          style = "Bold";
        };
        italic = {
          family = x.fontNameerm;
          style = "Italic";
        };
        bold_italic = {
          family = x.fontNameerm;
          style = "Bold Italic";
        };
        offset = {
          x = 0;
          y = 2;
        };
        glyph_offset = {
          x = 0;
          y = config.programs.alacritty.settings.font.offset.y / 2;
        };
        builtin_box_drawing = true;
      };
      keyboard.bindings = [
        {
          key = "K";
          mods = "Alt|Shift";
          action = "ScrollLineUp";
        }
        {
          key = "J";
          mods = "Alt|Shift";
          action = "ScrollLineDown";
        }
        {
          key = "k";
          mods = "Alt|Control";
          action = "IncreaseFontSize";
        }
        {
          key = "j";
          mods = "Alt|Control";
          action = "DecreaseFontSize";
        }
      ];
      cursor = {
        style = {
          shape = "Underline";
          blinking = "Off";
        };
        blink_interval = 250;
      };
      scrolling = {
        history = 10000;
        multiplier = 3;
      };
      selection = {
        semantic_escape_chars = ",│`|:\"' ()[]{}<>";
        save_to_clipboard = true;
      };
      shell = {
        program = "${pkgs.zsh}/bin/zsh";
      };
      colors = {
        primary = {
          background = "${x.base00}";
          foreground = "${x.base05}";
        };
        cursor = {
          text = "${x.base06}";
          cursor = "${x.base02}";
        };
        selection = {
          text = "${x.base07}";
          background = "${x.base03}";
        };
        normal = {
          black = "${x.base02}";
          red = "${x.base08}";
          green = "${x.base0B}";
          yellow = "${x.base0A}";
          blue = "${x.base0D}";
          magenta = "${x.base0E}";
          cyan = "${x.base0C}";
          white = "${x.base06}";
        };
        bright = {
          black = "${x.base03}";
          red = "${x.base08}";
          green = "${x.base0B}";
          yellow = "${x.base0A}";
          blue = "${x.base0D}";
          magenta = "${x.base0E}";
          cyan = "${x.base0C}";
          white = "${x.base07}";
        };
      };
    };
  };
}
