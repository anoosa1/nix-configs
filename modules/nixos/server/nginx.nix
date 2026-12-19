{
  flake.nixosModules.nginx = {
    services.nginx = {
      enable = true;
      recommendedTlsSettings = true;
      recommendedProxySettings = true;

      tailscaleAuth = {
        enable = true;
        virtualHosts = [ "tty.asherif.xyz" ];
        expectedTailnet = "dragon-armadillo.ts.net";
      };
    };
  };
}
