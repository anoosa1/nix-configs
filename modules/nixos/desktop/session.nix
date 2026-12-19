{ inputs, self, ... }: {
  flake.nixosModules.desktop-session = { lib, pkgs, ... }: {
    imports = [
      inputs.apkgs.nixosModules.awm
      self.nixosModules.atk-greeter
    ];

    programs.awm.enable = lib.mkDefault true;
    services.displayManager.atk-greeter = {
      enable = lib.mkDefault true;
      logs = {
        save = lib.mkDefault true;
        path = lib.mkDefault "/tmp/atk-greeter.log";
      };
    };

    nixpkgs.overlays = [
      (_final: prev: {
        khal = prev.khal.overrideAttrs {
          # Sphinx needs a string to include the man builder.
          sphinxBuilders = "html man";
        };
      })
    ];

    environment.systemPackages = [
      pkgs.bibata-cursors
      pkgs.brightnessctl
      pkgs.waylock
    ];

    # Home Manager needs the dconf D-Bus service during activation.
    programs.dconf.enable = true;
    programs.nix-ld.enable = true;
    services.accounts-daemon.enable = true;
    services.gnome.at-spi2-core.enable = true;
    services.gnome.gnome-keyring.enable = false;

    security.polkit.enable = true;
    security.pam.services.login.gnupg = {
      enable = true;
      noAutostart = true;
      storeOnly = true;
    };
  };
}
