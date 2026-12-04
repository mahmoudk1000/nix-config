{
  host,
  ...
}:

let
  disk = import ../../disks/default.nix {
    profile =
      host.diskProfile
        or (throw "host '${host.hostName}': set host.diskProfile to a named disk profile (see disks/README.md)");
    device = host.diskDevice or "/dev/nvme0n1";
  };
in
{
  # disko-managed disk layout (disks/default.nix), see README.
  # `enableConfig` derives the fileSystems (/, /boot, /home) from the
  # profile at evaluation time; disko also adds the dm-* kernel
  # modules LVM needs in the initrd. xfs/ext4 are built into the default
  # kernel, so no filesystem modules are needed.
  disko = {
    enableConfig = true;
    devices = disk.disko.devices;
  };
}
