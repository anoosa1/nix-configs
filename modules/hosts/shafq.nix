{ inputs, self, ... }: {
  flake.nixosConfigurations.shafq = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.shafq
      self.nixosModules.anas
      self.nixosModules.desktop
      self.nixosModules.nixos
      self.nixosModules.ssh
    ];
  };

  flake.nixosModules.shafq = { pkgs, ... }: {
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

    networking = {
      hostName = "shafq";
    };

    console = {
      font = "${pkgs.terminus_font}/share/consolefonts/ter-i32n.psf.gz";
    };

    hardware = {
      cpu.intel.updateMicrocode = true;

      #facetimehd = {
      #  enable = true;
      #  withCalibration = true;
      #};
    };

    programs.awm.enable = true;

    nix = {
      distributedBuilds = true;
      settings.builders-use-substitutes = true;
      buildMachines = [
        {
          hostName = "duhaa";
          sshUser = "anas";
          sshKey = "/home/anas/.local/etc/ssh/id_ed25519";
          systems = [ "x86_64-linux" ];
          protocol = "ssh-ng";
          maxJobs = 8;
          speedFactor = 4;
          supportedFeatures = [ "nixos-test" "benchmark" "big-parallel" "kvm" ];
        }
      ];
    };

    programs.ssh = {
      knownHosts.duhaa = {
        hostNames = [ "duhaa" "duhaa.dragon-armadillo.ts.net" ];
        publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB00e50P8Y689Hw2tBsC8vEe1XhQG6FrEP1HBBqxNGvS";
      };
      extraConfig = ''
        Host duhaa
          ConnectTimeout 5
      '';
    };
  };
}
