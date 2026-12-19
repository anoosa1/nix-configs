{
  flake.nixosModules.desktop-hardware = {
    powerManagement.enable = true;
    services.upower.enable = true;

    services.keyd = {
      enable = true;
      keyboards.default = {
        ids = [ "*" ];
        settings.main.capslock = "overload(control, esc)";
      };
    };
  };
}
