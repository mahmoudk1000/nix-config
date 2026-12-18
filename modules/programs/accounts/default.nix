{ enable, lib }:

{
  imports = lib.mkIf enable [
    ./accounts.nix
    ./thunderbird.nix
  ];

  services.imapnotify.enable = lib.mkIf.enable true;
}
