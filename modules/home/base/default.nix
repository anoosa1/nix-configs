{ self, ... }: {
  flake.homeModules.home = { pkgs, ... }: {
    imports = with self.homeModules; [
      direnv
      git
      gpg
      zsh
    ];

    home.stateVersion = "24.11";
    home.packages = [
      pkgs.apkgs.bat
      pkgs.bat-extras.batdiff
      pkgs.bat-extras.batgrep
      pkgs.bat-extras.batman
      pkgs.dust
      pkgs.eza
      pkgs.fd
      pkgs.file
      pkgs.fzf
      pkgs.ripgrep
      pkgs.rsync
    ];
  };
}
