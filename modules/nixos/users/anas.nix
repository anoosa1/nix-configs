{ inputs, self, ... }: {
  flake.nixosModules.anas = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.anas.imports = [
        self.homeModules.home
        self.homeModules.anas
        self.homeModules.ssh
      ];
    };

    users.groups.anas.gid = 1000;
    users.users.anas = {
      isNormalUser = true;
      linger = true;
      group = "anas";
      description = "Anas";
      extraGroups = [ "wheel" "audio" "immich" ];
      openssh = {
        authorizedPrincipals = [
          "anas@astra"
          "anas@aurora"
          "anas@apollo"
        ];

        authorizedKeys = {
          keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHhK2hN/aKRr12GA6dklSQbL+jG5iQ9OuvXzprvzfGc8 anas@apollo"
          ];
        };
      };
    };
  };
}
