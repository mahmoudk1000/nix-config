{ host }:

let
  wsl = [
    ./git.nix
    ./gnu.nix
    ./neovim
    ./nix.nix
    ./sofka.nix
    ./ssh.nix
    ./starship.nix
    ./superfile.nix
    ./tmux.nix
    ./zsh.nix
  ];

  shared = [
    ./2bwm.nix
    ./accounts
    ./alacritty.nix
    ./atuin.nix
    ./awesome
    ./bash.nix
    ./bitwarden.nix
    ./bspwm.nix
    ./chromium.nix
    ./devops
    ./fetch.nix
    ./firefox
    ./git.nix
    ./gnu.nix
    ./herbstluftwm.nix
    ./mpv.nix
    ./ncmpcpp
    ./neovim
    ./newsboat.nix
    ./nix.nix
    ./rofi.nix
    ./spotify.nix
    ./ssh.nix
    ./starship.nix
    ./thunar.nix
    ./tmux.nix
    ./urxvt.nix
    ./vencord.nix
    ./vscode
    ./wezterm.nix
    ./yt-dlp.nix
    ./zathura.nix
    ./zed.nix
    ./zsh.nix
  ];
in
{
  _module.args.enable = true;
  imports = if host.isWSL then wsl else shared;
}
