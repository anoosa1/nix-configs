{
  flake.homeModules.desktop-passwords = { config, pkgs, ... }: {
    services.pass-secret-service = {
      enable = true;
      storePath = "${config.xdg.dataHome}/passwords";
    };

    programs.password-store = {
      enable = true;
      package = pkgs.pass-wayland.withExtensions (ext: with ext; [
        pass-otp
        pass-import
        pass-genphrase
      ]);

      settings = {
        PASSWORD_STORE_DIR = "${config.xdg.dataHome}/passwords";
        PASSWORD_STORE_CLIP_TIME = "10";
      };
    };

    programs.rbw = {
      enable = true;
      settings = {
        email = "anas@asherif.xyz";
        base_url = "https://passwords.asherif.xyz";
        pinentry = pkgs.apkgs.bwmenu-pinentry;
      };
    };
  };
}
