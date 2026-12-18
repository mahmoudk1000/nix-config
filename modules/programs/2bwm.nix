{
  config,
  lib,
  x,
}:

{
  xresources.properties = lib.mkIf (config.xsession.windowManager.command == "2bwm") {
    "twobwm.border_width" = 10;
    "twobwm.outer_border" = 6;
    "twobwm.focus_color" = x.base0D;
    "twobwm.unfocus_color" = x.base02;
    "twobwm.fixed_color" = x.base0C;
    "twobwm.unkill_color" = x.base08;
    "twobwm.outer_border_color" = x.base00;
    "twobwm.fixed_unkill_color" = x.base0E;
    "twobwm.inverted_colors" = false;
    "twobwm.enable_compton" = true;
  };
}
