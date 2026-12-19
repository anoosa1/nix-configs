{ self, ... }: {
  flake.homeModules.anas = {
    imports = with self.homeModules; [
      session
      aliases
      xdg
    ];

    home.username = "anas";
    home.homeDirectory = "/home/anas";
    home.preferXdgDirectories = true;
  };
}
