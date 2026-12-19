{ self, ... }: {
  flake.nixosModules.security = {
    imports = with self.nixosModules; [
      authelia
      vaultwarden
    ];
  };
}
