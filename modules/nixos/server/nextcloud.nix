{
  flake.nixosModules.nextcloud = { pkgs, config, ... }: {
    sops.secrets."nextcloud/oidc".owner = "nextcloud";

    services.nextcloud = {
      enable = true;
      configureRedis = true;
      database.createLocally = true;
      home = "/data/lib/nextcloud";
      hostName = "hub.asherif.xyz";
      https = true;
      maxUploadSize = "16G";
      package = pkgs.nextcloud35;
      extraApps = {
        inherit (config.services.nextcloud.package.packages.apps)
          calendar
          contacts
          notes
          tasks
          news
          music
          cookbook
          user_oidc;
      };
      extraAppsEnable = true;

      settings = {
        allow_local_remote_servers = true;
        default_phone_region = "CA";
        overwriteprotocol = "https";

        user_oidc_default = {
          token_endpoint_auth_method = "client_secret_post";
        };
      };

      config = {
        dbtype = "pgsql";
      };
    };

    services.nginx.virtualHosts."hub.asherif.xyz" = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;
    };

    systemd.services.nextcloud-configure-oidc = {
      description = "Configure Authelia OIDC provider in Nextcloud";
      requires = [ "nextcloud-setup.service" ];
      after = [ "nextcloud-setup.service" "nextcloud.service" ];
      wantedBy = [ "multi-user.target" ];

      serviceConfig = {
        Type = "oneshot";
        User = "nextcloud";
        Group = "nextcloud";
        RemainAfterExit = true;
      };

      script = ''
        if [ ! -f /run/secrets/nextcloud/oidc ]; then
          echo "OIDC secret not found at /run/secrets/nextcloud/oidc — skipping provider setup"
          exit 0
        fi

        ${config.services.nextcloud.occ}/bin/nextcloud-occ user_oidc:provider Authelia \
          --clientid="nextcloud" \
          --clientsecret-file="/run/secrets/nextcloud/oidc" \
          --discoveryuri="https://auth.asherif.xyz/.well-known/openid-configuration" \
          --scope="openid profile email" \
          --endsessionendpointuri="https://auth.asherif.xyz/logout" \
          --mapping-uid="preferred_username" \
          --mapping-display-name="name" \
          --mapping-email="email" \
          --mapping-groups="groups" \
          --group-provisioning="1" \
          --unique-uid="0" \
          || true

        ${config.services.nextcloud.occ}/bin/nextcloud-occ app:enable files_external || true
      '';
    };
  };
}
