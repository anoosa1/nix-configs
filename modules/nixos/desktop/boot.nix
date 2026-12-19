{ self, ... }: {
  flake.nixosModules.desktop-boot = { pkgs, ... }: {
    imports = [ self.nixosModules.systemd-boot ];

    boot = {
      consoleLogLevel = 0;

      plymouth = {
        enable = true;
        theme = "catppuccin-mocha";
        themePackages = [
          (pkgs.catppuccin-plymouth.override { variant = "mocha"; })
        ];
      };

      kernelParams = [
        "quiet"
        "splash"
        "boot.shell_on_fail"
        "loglevel=3"
        "rd.systemd.show_status=false"
        "rd.udev.log_level=3"
        "udev.log_priority=3"
      ];
    };
  };
}
