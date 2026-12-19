{
  flake.nixosModules.networking = {
    services.resolved.enable = true;
    services.tailscale = {
      enable = true;
      useRoutingFeatures = "both";
    };
  };
}
