# Named disk profiles, selected by name — mirroring modules/themes, where a
# host picks one with `host.diskProfile` (see flake.nix).
#
# This file is also the disko CLI entry point:
#
#   nix run .#disko -- --mode disko ./disks/default.nix \
#     --argstr device /dev/nvme0n1
#
# See README.md in this directory for the layouts and the install workflow.
{
  profile ? "lvm-xfs-home",
  device ? throw "Set this to your disk device, e.g. /dev/nvme0n1",
  # the disko CLI injects its own args (pkgs, lib, mode, diskoFile, ...)
  ...
}:

let
  profiles = {
    # lvm(xfs)+home: unencrypted LVM xfs root + separate ext4 /home LV
    # outside of root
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
  # disko CLI shape
  disko = {
    enableConfig = false;
    devices = selected.devices { inherit device; };
  };

  # the raw selected profile, for NixOS-side consumers (e.g. host modules)
  profile = selected;
}
