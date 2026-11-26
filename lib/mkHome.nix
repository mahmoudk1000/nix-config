{
  inputs,
  nixpkgsFor,
  lib,
}:

{
  mkHome =
    {
      system,
      host,
      extraModules ? [ ],
    }:
    let
      cfg = {
        isWSL = false;
        disko = false;
      }
      // host;
    in
    inputs.home-manager.lib.homeManagerConfiguration rec {
      pkgs = nixpkgsFor.${system};
      modules = [
        ../home/${host.hostName}/home.nix
        inputs.agenix.homeManagerModules.default
        { _module.args.theme = import ../modules/themes { inherit (host) theme; }; }
        { _module.args.font = import ../modules/themes/font.nix { inherit pkgs; }; }
        { _module.args.lib = lib; }
      ]
      ++ extraModules;
      extraSpecialArgs = {
        host = cfg;
        inherit inputs;
        inherit (cfg) stateVersion;
      };
    };
}
