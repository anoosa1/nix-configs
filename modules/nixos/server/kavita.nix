{
  flake.nixosModules.kavita = {
    sops.secrets = {
      "kavita/token".owner = "kavita";
      "kavita/client_secret".owner = "kavita";
    };

    services.kavita = {
      enable = true;

      credentials = {
        token = "/run/secrets/kavita/token";
        client_secret = "/run/secrets/kavita/client_secret";
      };

      settings = {
        TokenKey = "@token@";

        OpenIdConnectSettings = {
          Authority = "https://auth.asherif.xyz";
          ClientId = "kavita";
          Enabled = true;
          Secret = "@client_secret@";
        };
      };
    };

    services.nginx.virtualHosts."books.asherif.xyz" = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;

      locations = {
        "/" = {
          proxyPass = "http://localhost:5000";
          proxyWebsockets = true;
        };
      };
    };
  };
}
