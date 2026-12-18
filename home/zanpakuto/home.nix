{
  pkgs,
  host,
  stateVersion,
  ...
}:

{
  imports = [
    ../../modules/configs
    ((import ../../modules/programs) { inherit host; })
  ];

  home = {
    inherit (host) username;
    inherit stateVersion;
    homeDirectory = "/home/${host.username}";
    extraOutputsToInstall = [ "man" ];
    packages = with pkgs; [
      curl
      imagemagick
      jq
      pi-coding-agent
      unzip
      wget
      xdg-utils
      xsel
    ];
  };

  programs = {
    devops.enable = true;
    home-manager.enable = true;
    network.enable = true;
  };
}
