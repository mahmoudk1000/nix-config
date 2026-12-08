{
  profile ? "lvm-xfs-home",
  device ? throw "Set this to your disk device, e.g. /dev/nvme0n1",
  ...
}:

let
  profiles = {
    lvm-xfs-home = import ./lvm-xfs-home.nix;
  };

  validProfiles = builtins.attrNames profiles;

  selected =
    if !builtins.elem profile validProfiles then
      throw "Error: Invalid disk profile '${profile}'. Valid disk profiles are: ${builtins.concatStringsSep ", " validProfiles}"
    else
      builtins.getAttr profile profiles;
in
{
  disko = {
    enableConfig = false;
    devices = selected.devices { inherit device; };
  };

  profile = selected;
}
