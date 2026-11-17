{
  config,
  lib,
  modulesPath,
  host,
  ...
}:

{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  boot = {
    initrd = {
      availableKernelModules = [
        "xhci_pci"
        "sr_mod"
        "acpi_call"
      ];
      kernelModules = [ "dm-snapshot" ];
    };
    blacklistedKernelModules = [
      "snd_pcsp"
      "pcspkr"
    ];
    kernelModules = [ "kvm-intel" ];
    extraModulePackages = with config.boot.kernelPackages; [
      acpi_call
      cpupower
      perf
    ];
  };

  fileSystems = lib.mkIf (host.disko != true) {
    "/" = {
      device = "/dev/linux/os";
      fsType = "xfs";
    };

    "/boot" = {
      device = "/dev/disk/by-label/BOOT";
      fsType = "vfat";
    };

    "/home" = {
      device = "/dev/disk/by-label/HOME";
      fsType = "ext4";
    };
  };

  swapDevices = [ ];

  powerManagement = {
    cpuFreqGovernor = lib.mkDefault "powersave";
  };
  nixpkgs.hostPlatform = "x86_64-linux";
  nix.settings.max-jobs = lib.mkDefault 8;
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
