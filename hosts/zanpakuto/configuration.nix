{
  host,
  ...
}:{
  imports = [
    ../common/core
    ./wsl.nix
    ./users.nix
    ./networking.nix
    ./programs.nix
  ];

  system.stateVersion = host.stateVersion;
}
