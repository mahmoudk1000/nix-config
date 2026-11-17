{
  host,
  pkgs,
  lib,
  ...
}:

let
  luksAgeFile = ../../secrets/systems/${host.hostName}-luks.age;

  hasLuksSecret = builtins.pathExists luksAgeFile;

  luksKeySource = pkgs.runCommand "labbi-luks-key" { nativeBuildInputs = [ pkgs.age ]; } ''
    age -d -i ${host.luksAgeKeyFile or "/root/.ssh/keys/${host.hostName}.agekey"} ${luksAgeFile} > $out
    chmod 0400 $out
  '';

  disk = import ../../disks/default.nix {
    profile =
      host.diskProfile
        or (throw "host '${host.hostName}': set host.diskProfile to a named disk profile (see disks/README.md)");
    device = host.diskDevice or "/dev/nvme0n1";
    passwordFile = if hasLuksSecret then "/run/agenix/systems/${host.hostName}-luks" else null;
  };

  luksName = disk.profile.luksName;
in
{
  age.secrets = lib.mkIf hasLuksSecret {
    "systems/${host.hostName}-luks" = {
      file = luksAgeFile;
      owner = "root";
    };
  };

  disko = {
    enableConfig = true;
    devices = disk.disko.devices;
  };

  boot = lib.mkMerge [
    {
      initrd.availableKernelModules = [ "btrfs" ];
    }

    (lib.mkIf hasLuksSecret {
      initrd.luks.devices.${luksName}.keyFile = "/run/keys/root-luks";
      initrd.secrets."/run/keys/root-luks" = luksKeySource;
    })
  ];
}
