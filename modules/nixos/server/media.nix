{ self, ... }: {
  flake.nixosModules.media = {
    imports = with self.nixosModules; [
      kavita
      immich
      qbittorrent
    ];
  };
}
