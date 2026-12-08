{
  description = "LVM: xfs root + separate ext4 /home";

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
              boot = {
                name = "boot";
                type = "EF02";
                size = "1M";
              };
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
            root = {
              size = "100G";
              content = {
                type = "filesystem";
                format = "xfs";
                mountpoint = "/";
              };
            };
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
