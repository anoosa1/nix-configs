{
  flake.nixosModules.nvidia = {
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia.open = true;
    hardware.nvidia.powerManagement.enable = true;
  };
}
