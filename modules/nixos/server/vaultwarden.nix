{
  flake.nixosModules.vaultwarden = {
    sops.secrets.vaultwarden.owner = "vaultwarden";

    services.vaultwarden = {
      enable = true;
      configureNginx = true;
      configurePostgres = true;
      dbBackend = "postgresql";
      domain = "passwords.asherif.xyz";
      environmentFile = "/run/secrets/vaultwarden";

      config = {
        EMAIL_CHANGE_ALLOWED = false;
        EMAIL_EXPIRATION_TIME = 300;
        SIGNUPS_ALLOWED = false;
        SIGNUPS_DOMAINS_WHITELIST = "asherif.xyz";
        SMTP_PORT = 587;
        SMTP_SECURITY = "starttls";
        SSO_AUTHORITY = "https://auth.asherif.xyz";
        SSO_CLIENT_ID = "vaultwarden";
        SSO_ENABLED = true;
        SSO_ONLY = false;
        SSO_SCOPES = "openid profile email offline_access";
      };
    };

    services.nginx.virtualHosts."passwords.asherif.xyz" = {
      acmeRoot = null;
      enableACME = true;
      forceSSL = true;
    };
  };
}
