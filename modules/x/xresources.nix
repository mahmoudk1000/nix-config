{ x }:

{
  xresources.extraConfig = ''
    *.background:   ${x.base00}
    *.foreground:   ${x.base05}
    *.cursorColor:  ${x.base05}

    *.color0:       ${x.base00}
    *.color1:       ${x.base08}
    *.color2:       ${x.base0B}
    *.color3:       ${x.base0A}
    *.color4:       ${x.base0D}
    *.color5:       ${x.base0E}
    *.color6:       ${x.base0C}
    *.color7:       ${x.base05}

    *.color8:       ${x.base03}
    *.color9:       ${x.base08}
    *.color10:      ${x.base0B}
    *.color11:      ${x.base0A}
    *.color12:      ${x.base0D}
    *.color13:      ${x.base0E}
    *.color14:      ${x.base0C}
    *.color15:      ${x.base07}
  '';
}
