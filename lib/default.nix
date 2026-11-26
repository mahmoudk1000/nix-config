{
  inputs,
  overlays ? [ ],
}:

let
  inherit (inputs) nixpkgs;

  supportedSystems = [
    "x86_64-linux"
    "aarch64-linux"
  ];

  nixpkgsFor = nixpkgs.lib.genAttrs supportedSystems (
    system:
    import nixpkgs {
      inherit system overlays;
    }
  );

  lib = nixpkgsFor.x86_64-linux.lib // {
    inherit supportedSystems nixpkgsFor;
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
  };

in
lib
// {
  inherit
    (import ./mkHost.nix {
      inherit inputs nixpkgsFor lib;
    })
    mkHost
    ;

  inherit
    (import ./mkHome.nix {
      inherit inputs nixpkgsFor lib;
    })
    mkHome
    ;
}
