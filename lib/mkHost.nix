{
  inputs,
  lib,
}:

{
  mkHost =
    {
      system,
      pkgs,
      host,
      extraModules ? [ ],
      includeHomeManager ? true,
    }:
    let
      cfg = {
        isWSL = false;
        disko = false;
      }
      // host;

      homeManagerModule = {
        imports = [ inputs.home-manager.nixosModules.home-manager ];

        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;

          extraSpecialArgs = {
            host = cfg;
            inherit inputs;
            inherit (host) stateVersion;
          };

          sharedModules = [
            inputs.spicetify-nix.homeManagerModules.default
            inputs.agenix.homeManagerModules.default
            {
              _module.args = {
                x = import ../themes {
                  inherit (host) theme;
                  inherit pkgs;
                };
              };
            }
          ];

          users.${host.username} = import ../home/${host.hostName}/home.nix {
            inherit inputs pkgs lib;
            host = cfg;
            inherit (host) stateVersion;
          };
        };
      };
    in
    inputs.nixpkgs.lib.nixosSystem {
      inherit system pkgs;

      specialArgs = {
        host = cfg;
        inherit inputs;
      };

      modules = [
        inputs.nur.modules.nixos.default
        inputs.agenix.nixosModules.default
        ../hosts/${host.hostName}/configuration.nix
      ]
      ++ lib.optional includeHomeManager homeManagerModule
      ++ extraModules;
    };
}
