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

  forAllSystems = nixpkgs.lib.genAttrs supportedSystems;

  nixpkgsFor = forAllSystems (
    system:
    import nixpkgs {
      inherit system overlays;
    }
  );

  lib = nixpkgs.lib // {
    inherit supportedSystems forAllSystems nixpkgsFor;
  };
in
lib
// {
  inherit (import ./mkHost.nix { inherit inputs lib; }) mkHost;
}
