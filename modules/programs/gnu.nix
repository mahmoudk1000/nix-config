{
  enable,
  config,
  lib,
  pkgs,
  ...
}:

{
  programs = {
    eza = {
      inherit enable;
      git = true;
      icons = "auto";
      enableZshIntegration = true;
      extraOptions = [
        "--header"
        "--group-directories-first"
        "--octal-permissions"
      ];
    };
    bat = {
      inherit enable;
      config = {
        pager = "less -FR";
        theme = "base16";
      };
      extraPackages = with pkgs.bat-extras; [
        batdiff
        batman
        batgrep
        batwatch
        batpipe
      ];
    };
    btop = {
      inherit enable;
      settings = {
        color_theme = "Default";
        theme_background = false;
        vim_keys = true;
      };
    };
    zoxide = {
      inherit enable;
      enableZshIntegration = true;
      options = [ "--cmd cd" ];
    };
  };

  home.sessionVariables = lib.mkMerge [
    {
      PAGER = "less -FR";
    }

    (lib.mkIf config.programs.btop.enable {
      MANPAGER = "sh -c 'col -bx | bat -l man -p'";
      MANROFFOPT = "-c";
    })
  ];
}
