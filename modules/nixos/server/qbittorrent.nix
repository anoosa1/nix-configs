{
  flake.nixosModules.qbittorrent = {
    services.qbittorrent = {
      enable = true;
      webuiPort = 9251;
      openFirewall = true;
    };

    services.nginx.virtualHosts."torrent.asherif.xyz" = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;

      locations = {
        "/" = {
          proxyPass = "http://localhost:9251";
          proxyWebsockets = true;
        };
      };
    };
  };
}
