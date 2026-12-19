{
  flake.nixosModules.desktop-networking = { lib, ... }: {
    networking = {
      useDHCP = lib.mkDefault true;
      networkmanager.enable = true;
      firewall = {
        enable = true;
        allowPing = false;
      };
    };
  };
}
