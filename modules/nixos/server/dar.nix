{ inputs, ... }: {
  flake.nixosModules.dar = { pkgs, config, ... }: {
    imports = [ inputs.dar.nixosModules.default ];

    sops.secrets.gitea.restartUnits = [ "dar.service" ];

    services.dar = {
      enable = true;
      origin = "https://dar.asherif.xyz";
      configureNginx = true;

      package = inputs.dar.packages.${pkgs.stdenv.hostPlatform.system}.dar;

      oidc.clients.gitea = {
        name = "Gitea";
        requirePkce = false;
        secretFile = config.sops.secrets."gitea".path;
        type = "confidential";

        scopes = [ "openid" "profile" "email" "groups" ];

        redirectUris = [
          "https://git.asherif.xyz/user/oauth2/asherif.xyz/callback"
        ];
      };

      agent = {
        enable = true;
        package = pkgs.apkgs.codex;
        claude.package = pkgs.apkgs.claude-code;
        userId = "2d81f169-5a28-4b3a-b404-2b2f3f57b179";
        gitHosts = [ "github.com" ];
      };

      photos.immichAllowLocalHost = true;

      apps = [
        inputs.dar.packages.${pkgs.stdenv.hostPlatform.system}.prayer-times
      ];
    };

    services.nginx.virtualHosts."dar.asherif.xyz".acmeRoot = null;
  };
}
