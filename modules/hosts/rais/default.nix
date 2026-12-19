{ inputs, self, ... }: {
  flake.nixosConfigurations.rais = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      anas
      rais
      nixos
      server
      ssh
    ];
  };

  flake.nixosModules.rais = { lib, ... }: {
    imports = [
      ./_hardware.nix
      ./_storage.nix
      inputs.disko.nixosModules.disko
      self.nixosModules.systemd-boot

      self.nixosModules.dar
      self.nixosModules.gitea
      self.nixosModules.home-assistant
      self.nixosModules.nextcloud
      self.nixosModules.paperless
      self.nixosModules.searx

      self.nixosModules.media
      self.nixosModules.minecraft
      self.nixosModules.samba
      self.nixosModules.security
    ];

    networking = {
      hostName = "rais";
      nameservers = [ "100.100.100.100" "1.1.1.1" "1.0.0.1" ];
      search = [ "tail999916.ts.net" ];
      useNetworkd = true;
      useDHCP = lib.mkDefault true;

      hosts."127.0.0.1" = [
        "search.asherif.xyz"
        "hub.asherif.xyz"
        "home.asherif.xyz"
        "git.asherif.xyz"
        "x.asherif.xyz"
        "auth.asherif.xyz"
        "qbit.asherif.xyz"
        "tty.asherif.xyz"
        "memory.asherif.xyz"
        "chat.asherif.xyz"
        "searxng.asherif.xyz"
      ];

      firewall = {
        enable = true;
        allowPing = false;
      };
    };

    services.tailscale.interfaceName = "userspace-networking";
  };
}
