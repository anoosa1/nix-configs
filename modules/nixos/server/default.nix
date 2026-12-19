{ self, ... }: {
  flake.nixosModules.server = {
    imports = with self.nixosModules; [
      server-secrets
      acme
      nginx
      postgresql
    ];
  };
}
