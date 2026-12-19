{
  disko = {
    devices = {
      disk = {
        main = {
          type = "disk";
          device = "/dev/disk/by-id/ata-LITEONIT_LCS-128L9S-11_2.5_7mm_128GB_TW0XRV8D550854921081";

          content = {
            type = "gpt";

            partitions = {
              ESP = {
                priority = 1;
                name = "ESP";
                start = "1M";
                end = "128M";
                type = "EF00";

                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = [ "umask=0077" ];
                };
              };

              root = {
                size = "100%";

                content = {
                  extraArgs = [ "-f" ]; # Override existing partition
                  type = "btrfs";

                  subvolumes = {
                    "/root" = {
                      mountpoint = "/";

                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };

                    "/nix" = {
                      mountpoint = "/nix";

                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };
                  };
                };
              };
            };
          };
        };

        nvme = {
          type = "disk";
          device = "/dev/disk/by-id/nvme-nvme.1dee-484253453239333132343031343330-485020535344204558393230203235364742-00000001";

          content = {
            type = "gpt";

            partitions = {
              home = {
                size = "100%";

                content = {
                  extraArgs = [ "-f" ];
                  mountpoint = "/home";
                  type = "btrfs";

                  subvolumes = {
                    "/anas" = {
                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };

                    "/persist" = {
                      mountpoint = "/nix/persist";

                      mountOptions = [
                        "compress=zstd"
                        "noatime"
                      ];
                    };
                  };

                  swap = {
                    swapfile = {
                      size = "16G";
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
  };

  fileSystems."/nix/persist".neededForBoot = true;

  environment.persistence."/nix/persist" = {
    enable = true;
    hideMounts = true;

    directories = [
      "/var/log"
      "/var/lib/bluetooth"
      "/var/lib/nixos"
      "/var/lib/systemd/coredump"
      "/etc/NetworkManager/system-connections"
      { directory = "/var/lib/colord"; user = "colord"; group = "colord"; mode = "u=rwx,g=rx,o="; }
    ];

    files = [
      "/etc/machine-id"
    ];
  };
}
