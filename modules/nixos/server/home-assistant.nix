{
  flake.nixosModules.home-assistant = {
    services.home-assistant = {
      enable = true;

      extraComponents = [
        "analytics"
        "auth"
        "backup"
        "esphome"
        "ffmpeg"
        "homekit_controller"
        "http"
        "isal"
        "media_player"
        "met"
        "mobile_app"
        "radio_browser"
        "tts"
        "websocket_api"
      ];

      extraPackages = python3Packages: with python3Packages; [
        psycopg2
      ];

      config = {
        default_config = {};

        http = {
          server_host = "127.0.0.1";
          trusted_proxies = [ "127.0.0.1" ];
          use_x_forwarded_for = true;
        };

        recorder = {
          db_url = "postgresql://@/hass";
        };
      };
    };

    services.postgresql = {
      ensureDatabases = [ "hass" ];
      ensureUsers = [
        {
          name = "hass";
          ensureDBOwnership = true;
        }
      ];
    };

    services.nginx.virtualHosts."home.asherif.xyz" = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;
      locations."/" = {
        proxyPass = "http://localhost:8123";
        proxyWebsockets = true;
      };
    };
  };
}
