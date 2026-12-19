{ pkgs, ... }: {
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    kernelModules = [ "kvm-intel" ];
    extraModulePackages = [ ];

    initrd = {
      availableKernelModules = [ "xhci_pci" "ahci" "usb_storage" "usbhid" "sd_mod" ];
      kernelModules = [ ];
    };
  };

  fileSystems = {
    "/" = {
      device = "/dev/disk/by-uuid/5a64d9bc-5366-4032-8cee-8e35ef347e67";
      fsType = "ext4";
    };

    "/boot" = {
      device = "/dev/disk/by-uuid/B92E-64CC";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/98ab2804-64e6-4a71-afec-4d9a69310470"; }
  ];

  hardware = {
    cpu.intel.updateMicrocode = true;

    #facetimehd = {
    #  enable = true;
    #  withCalibration = true;
    #};
  };
}
