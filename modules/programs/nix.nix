{ config, enable, ... }:

{
  programs.nix-your-shell = {
    inherit enable;
    enableZshIntegration = config.programs.zsh.enable;
  };
}
