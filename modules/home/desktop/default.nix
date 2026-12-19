{ inputs, self, ... }: {
  flake.homeModules.desktop = { lib, pkgs, ... }: {
    imports = [
      self.homeModules.ashell
      inputs.apkgs.homeModules.awm
      self.homeModules.desktop-passwords
      self.homeModules.qutebrowser
    ];

    programs.ashell.enable = lib.mkDefault true;
    programs.awm.enable = lib.mkDefault true;

    home.packages = with pkgs; [
      apkgs.handler
      apkgs.bwmenu
      apkgs.aview
      apkgs.bemenu
      gamescope
      keyutils
      libnotify
      mpv
      pulsemixer
      rbw
      steamguard-cli
      wl-clipboard
      wtype
    ];

    dconf.settings = {
      "org/a11y/Status".IsEnabled = true;
      "org/gnome/desktop/interface".toolkit-accessibility = true;
    };
  };
}
