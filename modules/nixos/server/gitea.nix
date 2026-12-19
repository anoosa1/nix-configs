{
  flake.nixosModules.gitea = { lib, ... }: {
    services.gitea = {
      enable = true;

      settings = {
        server = {
          SSH_PORT = 22;
          PROTOCOL = "http+unix";
          ROOT_URL = "https://git.asherif.xyz";
          DOMIAIN = "git.asherif.xyz";
          LANDING_PAGE = "/anoosa";
        };

        admin = {
          EXTERNAL_USER_DISABLED_FEATURES = "manage_mfa,manage_credentials";
        };

        session = {
          COOKIE_SECURE = true;
        };

        service = {
          ALLOW_ONLY_EXTERNAL_REGISTRATION = true;
          DISABLE_REGISTRATION = true;
          ENABLE_BASIC_AUTHENTICATION = false;
          ENABLE_PASSWORD_SIGNIN_FORM = false;
          SHOW_REGISTRATION_BUTTON = false;
        };

        openid = {
          ENABLE_OPENID_SIGNIN = false;
          ENABLE_OPENID_SIGNUP = true;
          WHITELISTED_URIS = "auth.asherif.xyz";
        };

        ui = {
          DEFAULT_THEME = "catppuccin-mocha-pink";
          THEMES =
            let
              flavors = [ "latte" "frappe" "macchiato" "mocha" ];
              accents = [
                "rosewater" "flamingo" "pink" "mauve" "red" "maroon" "peach"
                "yellow" "green" "teal" "sky" "sapphire" "blue" "lavender"
              ];
            in lib.concatMapStringsSep "," (flavor:
              lib.concatMapStringsSep "," (accent: "catppuccin-${flavor}-${accent}") accents
            ) flavors;
        };
      };

      lfs = {
        enable = true;
      };

      database = {
        createDatabase = true;
        type = "postgres";
      };
    };

    services.nginx.virtualHosts."git.asherif.xyz" = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;

      extraConfig = ''
        client_max_body_size 0;
      '';

      locations = {
        "/" = {
          proxyPass = "http://unix:/run/gitea/gitea.sock:/";
        };

        #"/user/login" = {
        #  return = "302 /user/oauth2/authelia";
        #};
      };
    };
  };
}
