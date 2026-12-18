{ enable, x }:

{
  programs = {
    zathura = {
      inherit enable;
      options = {
        font = "${x.fontName} 10";
        notification-error-bg = x.base03;
        notification-error-fg = x.base0F;
        notification-warning-bg = x.base05;
        notification-warning-fg = x.base02;
        notification-bg = x.base00;
        notification-fg = x.base02;
        completion-bg = x.base00;
        completion-fg = x.base0A;
        completion-group-bg = x.base00;
        completion-group-fg = x.base0A;
        completion-highlight-bg = x.base02;
        completion-highlight-fg = x.base0F;
        index-bg = x.base00;
        index-fg = x.base0F;
        index-active-bg = x.base02;
        index-active-fg = x.base0F;
        inputbar-bg = x.base00;
        inputbar-fg = x.base0F;
        statusbar-bg = x.base00;
        statusbar-fg = x.base0F;
        highlight-color = x.base06;
        highlight-active-color = x.base07;
        default-bg = x.base00;
        default-fg = x.base0F;
        render-loading = true;
        render-loading-fg = x.base00;
        render-loading-bg = x.base0F;
        recolor-lightcolor = x.base00;
        recolor-darkcolor = x.base0F;
        adjust-open = "width";
        recolor = true;
        guioptions = "s";
        smooth-scroll = "true";
        statusbar-home-tilde = "true";
        incremental-search = "true";
      };
      mappings = {
        "<Right>" = "navigate next";
        "D" = "toggle_page_mode";
        "<C-Tab>" = "toggle_statusbar";
      };
    };
  };
}
