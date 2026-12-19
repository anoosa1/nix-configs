{
  flake.nixosModules.acme = {
    sops.secrets.cloudflare.owner = "acme";

    security.acme = {
      acceptTerms = true;

      defaults = {
        email = "anas@asherif.xyz";
        dnsProvider = "cloudflare";
        dnsResolver = "1.1.1.1:53";
        credentialFiles = {
          "CF_DNS_API_TOKEN_FILE" = "/run/secrets/cloudflare";
        };
      };
    };
  };
}
