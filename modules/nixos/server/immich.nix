{
  flake.nixosModules.immich = {
    services.immich.enable = true;

    services.nginx.virtualHosts."photos.asherif.xyz" = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;

      locations = {
        "/" = {
          proxyPass = "http://localhost:2283";
          proxyWebsockets = true;

          extraConfig = ''
            client_max_body_size 10G;
          '';
        };
      };
    };
  };
}
