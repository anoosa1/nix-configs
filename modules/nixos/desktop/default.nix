{ self, ... }: {
  flake.nixosModules.desktop = {
    imports = with self.nixosModules; [
      desktop-boot
      desktop-networking
      desktop-hardware
      desktop-audio
      desktop-session
    ];

    environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];

    home-manager.users.anas = {
      imports = [
        self.homeModules.stylix
        self.homeModules.desktop
      ];

      home.pointerCursor.dotIcons.enable = false;
    };
  };
}
