{
  flake.nixosModules.system-defaults = {
    system.stateVersion = "24.11";
    time.timeZone = "America/Toronto";
    time.hardwareClockInLocalTime = true;
    i18n.defaultLocale = "en_US.UTF-8";

    hardware.enableAllFirmware = true;
    hardware.graphics.enable = true;

    security.pam.services = {
      su.requireWheel = true;
      system-login.failDelay = {
        enable = true;
        delay = 4000000;
      };
    };

    services.speechd.enable = false;
    services.dbus = {
      enable = true;
      implementation = "broker";
    };
  };
}
