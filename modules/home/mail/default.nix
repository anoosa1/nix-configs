{ self, ... }: {
  flake.homeModules.email = { pkgs, ... }: {
    imports = with self.homeModules; [
      mail-accounts
      mail-sync
      neomutt
      newsboat
    ];

    home.packages = [ pkgs.cyrus-sasl-xoauth2 ];
  };
}
