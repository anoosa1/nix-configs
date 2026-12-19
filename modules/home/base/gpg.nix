{
  flake.homeModules.gpg = { config, pkgs, ... }: {
    programs.gpg = {
      enable = true;
      homedir = "${config.xdg.dataHome}/gnupg";
    };

    services.gpg-agent = {
      enable = true;
      enableZshIntegration = true;
      defaultCacheTtl = 54000;
      maxCacheTtl = 54000;

      extraConfig = ''
        allow-preset-passphrase
      '';

      pinentry = {
        package = pkgs.apkgs.amenu-pinentry;
        program = "amenu-pinentry";
      };
    };
  };
}
