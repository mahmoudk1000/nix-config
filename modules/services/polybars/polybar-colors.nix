{ pkgs, x }:

{
  services.polybar = {
    enable = true;
    script = ''
      # WM does this job
    '';
    package = pkgs.polybar.override {
      alsaSupport = true;
      pulseSupport = true;
    };
    config = {
      "bar/main" = {
        font-0 = "${x.fontName}:style=Semibold:size=9;3";
        font-1 = "NotoMono Nerd Font:size=10;3";
        monitor = "eDP-1";
        height = 35;
        width = "80%";
        offset-x = "10%";
        offset-y = 0;
        bottom = "true";
        border-size = 0;
        module-margin = 0;
        padding = 3;
        radius-top = 4;
        underline-size = 3;
        fixed-center = true;
        wm-restack = "generic";
        modules-left = "ewmh";
        modules-center = "time";
        modules-right = "pulseaudio backlight bluetooth battery";
        background = x.base00;
        border-color = x.base0D;
        foreground = x.base05;
      };
      "module/ewmh" = {
        type = "internal/xworkspaces";
        enable-click = true;
        enable-scroll = true;
        label-active = "⭕";
        label-active-padding = 1;
        label-active-foreground = x.base0D;
        label-active-underline = x.base0D;
        label-occupied = "⭕";
        label-occupied-padding = 1;
        label-occupied-foreground = x.base04;
        label-occupied-underline = x.base04;
        label-urgent = "⭕";
        label-urgent-padding = 1;
        label-urgent-foreground = x.base08;
        label-urgent-underline = x.base08;
        label-empty = "⬤";
        label-empty-padding = 1;
        label-empty-foreground = x.base03;
        label-empty-underline = x.base03;
      };
      "module/battery" = {
        type = "internal/battery";
        full-at = 99;
        battery = "BAT0";
        adapter = "ADP0";
        poll-interval = 5;
        format-charging = "ﮣ <label-charging>";
        format-charging-padding = 2;
        format-charging-foreground = x.base0B;
        format-charging-underline = x.base0B;
        format-discharging = " <label-discharging>";
        format-discharging-padding = 2;
        format-discharging-foreground = x.base0B;
        format-discharging-underline = x.base0B;
        format-full = " <label-full>";
        format-full-padding = 2;
        format-full-foreground = x.base0D;
        format-full-underline = x.base0D;
      };
      "module/backlight" = {
        type = "custom/script";
        exec = ''echo "$(light | cut -d. -f1)"'';
        format = " <label>";
        format-padding = 2;
        format-foreground = x.base0A;
        format-underline = x.base0A;
        interval = 0;
      };
      "module/pulseaudio" = {
        type = "internal/pulseaudio";
        label-volume = "%percentage%";
        format-volume = "  <label-volume>";
        format-volume-padding = 2;
        format-volume-foreground = x.base0E;
        format-volume-underline = x.base0E;
        label-muted = "  Muted";
        label-muted-padding = 2;
        label-muted-foreground = x.base0E;
        label-muted-underline = x.base05;
      };
      "module/time" = {
        type = "internal/date";
        interval = 1;
        time = "%H:%M";
        date = "%b %d,";
        format = "  <label>";
        format-padding = 2;
        format-foreground = x.base0C;
        format-underline = x.base0C;
        label = "%date% %time%";
      };
      "module/bluetooth" = {
        type = "custom/script";
        exec = "~/.bin/rofi-bluetooth --status";
        interval = 1;
        click-left = "~/.bin/rofi-bluetooth";
        format = "<label>";
        format-padding = 2;
        format-foreground = x.base0D;
        format-underline = x.base0D;
      };
    };
  };
}
