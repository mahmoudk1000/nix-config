# lvm(xfs)+home — unencrypted xfs root in LVM + separate /home
#
# The only disk profile for now. Everything below the ESP is one LVM
# physical volume (VG `main`); the root filesystem is a plain xfs logical
# volume (with /nix and /persist as regular directories on it); /home lives
# on its own logical volume outside of root, so home data stays intact when
# root is reformatted or the system is reinstalled.
#
# Layout:
#   part      size   fs       mount
#   boot      1M     GPT      -
#   ESP       1G     vfat     /boot
#   LVM       rest   LVM2     -
#     root              xfs    /
#     home              ext4   /home
{
  description = "Unencrypted LVM: xfs root + separate ext4 /home";

  # Build the disko device table for a raw disk:
  #   - device: the raw disk (e.g. /dev/nvme0n1)
  devices =
    { device }:
    {
      disk = {
        main = {
          inherit device;
          type = "disk";
          content = {
            type = "gpt";
            partitions = {
              # GPT protective boot record
              boot = {
                name = "boot";
                type = "EF02";
                size = "1M";
              };

              # UEFI ESP for the systemd-boot EFI stub
              esp = {
                name = "ESP";
                type = "EF00";
                size = "1G";
                label = "ESP";
                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = [ "defaults" ];
                };
              };

              # Everything else is one LVM physical volume
              lvm = {
                name = "LVM";
                type = "8E33";
                size = "100%";
                label = "LVM";
                content = {
                  type = "lvm_pv";
                  vg = "main";
                };
              };
            };
          };
        };
      };

      lvm_vg = {
        main = {
          type = "lvm_vg";
          lvs = {
            # Root: plain xfs
            root = {
              size = "100G";
              content = {
                type = "filesystem";
                format = "xfs";
                mountpoint = "/";
              };
            };

            # Home on its own LV, outside of root (takes the rest of the VG)
            home = {
              size = "100%FREE";
              content = {
                type = "filesystem";
                format = "ext4";
                mountpoint = "/home";
                extraArgs = [
                  "-L"
                  "HOME"
                  "-f"
                ];
              };
            };
          };
        };
      };
    };
}
