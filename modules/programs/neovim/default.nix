{
  enable,
  lib,
  pkgs,
  ...
}:

let
  allGrammears = pkgs.vimUtils.buildVimPlugin {
    name = "treesitter-all-parsers";
    src = pkgs.symlinkJoin {
      name = "treesitter-all-parsers-src";
      paths = pkgs.vimPlugins.nvim-treesitter.withAllGrammars.dependencies;
    };
  };

  arborist-queries = pkgs.vimUtils.buildVimPlugin {
    name = "queries";
    src = pkgs.fetchFromGitHub {
      owner = "arborist-ts";
      repo = "queries";
      rev = "3b04b0b3ca63b010f0f5f8dd87191f4e498c5267";
      hash = "sha256-zAUaMUGxOVNxRx2BaBppW9WN8/8HFU/67Ybt+TIQQUc=";
    };
  };
in
{
  imports = [ ./theme.nix ];

  xdg.configFile = lib.mkIf enable {
    "nvim/lua".source = ./lua;
    "nvim/queries".source = ./queries;
    "nvim/ftplugin".source = ./ftplugin;
  };

  programs.neovim = {
    inherit enable;
    initLua = builtins.readFile ./init.lua;
    package = pkgs.neovim-unwrapped;
    vimAlias = true;
    defaultEditor = true;
    withNodeJs = true;
    withPython3 = true;
    withRuby = false;
    waylandSupport = false;
    extraPackages =
      with pkgs;
      [
        ansible-lint
        bash-language-server
        checkmake
        deadnix
        docker-compose-language-service
        dockerfile-language-server
        fd
        file
        gcc
        hadolint
        helm-ls
        kdePackages.qtdeclarative
        markdownlint-cli
        marksman
        nil
        nixfmt
        ripgrep
        shellcheck
        shfmt
        sqls
        statix
        terraform-ls
        tflint
        typos
        vscode-langservers-extracted
        yamlfix
        yaml-language-server
        yamllint
      ]
      ++ (with pkgs.python3Packages; [
        pynvim
      ]);
    plugins = with pkgs.vimPlugins; [
      allGrammears
      arborist-queries
      blink-cmp
      blink-pairs
      conform-nvim
      fff-nvim
      friendly-snippets
      gitsigns-nvim
      guess-indent-nvim
      indent-blankline-nvim
      lualine-nvim
      lze
      lzextras
      mini-files
      mini-hipatterns
      mini-icons
      nvim-lint
      nvim-lspconfig
      tmux-nvim
      vimtex
    ];
  };
}
