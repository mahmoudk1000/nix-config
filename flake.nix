{
  description = "mahmoudk1000's nixos config";

  nixConfig = {
    extra-substituters = [
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
      "https://fortuneteller2k.cachix.org"
    ];
    extra-trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "fortuneteller2k.cachix.org-1:kXXNkMV5yheEQwT0I4XYh1MaCSz+qg72k8XAi2PthJI="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nur.url = "github:nix-community/NUR";
    agenix.url = "github:ryantm/agenix";
    wezterm.url = "github:wez/wezterm/main?dir=nix";

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs-f2k = {
      url = "github:moni-dz/nixpkgs-f2k";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sofka = {
      url = "github:nklmilojevic/sofka";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    let
      overlays = [
        (import ./overlays)
        inputs.nur.overlays.default
        inputs.nixpkgs-f2k.overlays.window-managers
        inputs.agenix.overlays.default
        inputs.sofka.overlays.default
      ];

      lib = import ./lib { inherit inputs overlays; };

      hosts = {
        labbi = {
          system = "x86_64-linux";
          username = "mahmoud";
          theme = "melle";
          stateVersion = "22.05";
          disko = true;
          diskProfile = "lvm-xfs-home";
          diskDevice = "/dev/sda";
          extraModules = [ inputs.disko.nixosModules.disko ];
        };
        zanpakuto = {
          system = "x86_64-linux";
          username = "farouk";
          theme = "midnight";
          stateVersion = "24.11";
          isWSL = true;
          extraModules = [ inputs.nixos-wsl.nixosModules.wsl ];
        };
      };
    in
    {
      packages = lib.forAllSystems (system: {
        disko = inputs.disko.packages.${system}.disko;
      });

      nixosConfigurations = lib.mapAttrs (
        hostName: host:
        lib.mkHost {
          inherit (host) system extraModules;
          pkgs = lib.nixpkgsFor.${host.system};
          host = host // {
            inherit hostName;
          };
        }
      ) hosts;

      devShells = lib.forAllSystems (
        system:
        let
          pkgs = lib.nixpkgsFor.${system};
        in
        {
          default = pkgs.mkShell {
            packages = [
              inputs.agenix.packages.${system}.default
              pkgs.git
              pkgs.vim
            ];
          };
        }
      );
    };
}
