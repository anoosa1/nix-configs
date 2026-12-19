{ self, ... }: {
  flake.nixosModules.nixos = {
    imports = with self.nixosModules; [
      nix
      system-defaults
      console
      shell
      starship
      packages
      networking
    ];

    environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];
  };
}
