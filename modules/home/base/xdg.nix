{
  flake.homeModules.xdg = { config, pkgs, ... }: {
    gtk.gtk2.configLocation = "${config.xdg.configHome}/gtk-2.0/gtkrc";
    xresources.path = "${config.xdg.configHome}/Xresources";

    xdg = {
      cacheHome = "${config.home.homeDirectory}/.local/var/cache";
      configHome = "${config.home.homeDirectory}/.local/etc";
      stateHome = "${config.home.homeDirectory}/.local/var/state";
      dataHome = "${config.home.homeDirectory}/.local/share";

      configFile."pam-gnupg".text = ''
        ${config.xdg.dataHome}/gnupg
        747A44E46090994046AC67263B6DE63E45837BA9
      '';

      userDirs = {
        enable = true;
        createDirectories = false;
        setSessionVariables = false;
        desktop = "${config.home.homeDirectory}/desktop";
        documents = "${config.home.homeDirectory}/docs";
        download = "${config.home.homeDirectory}/dls";
        music = "${config.home.homeDirectory}/audio";
        pictures = "${config.home.homeDirectory}/pics";
        videos = "${config.home.homeDirectory}/vids";
        publicShare = "${config.xdg.userDirs.documents}/public";
        templates = "${config.xdg.userDirs.documents}/templates";
      };

      portal = {
        enable = true;
        xdgOpenUsePortal = true;
        # amenu for the dialogs it implements, gtk for everything else.
        config.common = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.FileChooser" = [ "amenu" ];
          "org.freedesktop.impl.portal.AppChooser" = [ "amenu" ];
          "org.freedesktop.impl.portal.Access" = [ "amenu" ];
        };

        extraPortals = [
          pkgs.apkgs.amenu-portal
          pkgs.xdg-desktop-portal-gtk
        ];
      };
    };
  };
}
