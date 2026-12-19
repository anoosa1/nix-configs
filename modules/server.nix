{
  inputs,
  self,
  ...
}:
{
  flake.nixosModules.server = { pkgs, lib, config, ... }: {
    imports = [
      inputs.dar.nixosModules.default
      inputs.sops-nix.nixosModules.sops
      self.nixosModules.media
      self.nixosModules.minecraft
      self.nixosModules.security
      #self.nixosModules.vpn
    ];

    ## sops
    sops = {
      defaultSopsFile = "${inputs.secrets}/secrets.yaml";
      defaultSopsFormat = "yaml";

      age = {
        keyFile = "/home/anas/.local/etc/sops/age/keys.txt";
      };

      secrets = {
        "cloudflare" = {
          owner = "acme";
        };

        "paperless" = {
          owner = "paperless";
        };

        "searxng" = {
          owner = "searx";
        };

        "nextcloud/oidc" = {
          owner = "nextcloud";
        };

        "gitea" = {
          restartUnits = [ "dar.service" ];
        };
      };
    };

    services = {
      dar = {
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

      gitea = {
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
            THEMES = "catppuccin-latte-rosewater,catppuccin-latte-flamingo,catppuccin-latte-pink,catppuccin-latte-mauve,catppuccin-latte-red,catppuccin-latte-maroon,catppuccin-latte-peach,catppuccin-latte-yellow,catppuccin-latte-green,catppuccin-latte-teal,catppuccin-latte-sky,catppuccin-latte-sapphire,catppuccin-latte-blue,catppuccin-latte-lavender,catppuccin-frappe-rosewater,catppuccin-frappe-flamingo,catppuccin-frappe-pink,catppuccin-frappe-mauve,catppuccin-frappe-red,catppuccin-frappe-maroon,catppuccin-frappe-peach,catppuccin-frappe-yellow,catppuccin-frappe-green,catppuccin-frappe-teal,catppuccin-frappe-sky,catppuccin-frappe-sapphire,catppuccin-frappe-blue,catppuccin-frappe-lavender,catppuccin-macchiato-rosewater,catppuccin-macchiato-flamingo,catppuccin-macchiato-pink,catppuccin-macchiato-mauve,catppuccin-macchiato-red,catppuccin-macchiato-maroon,catppuccin-macchiato-peach,catppuccin-macchiato-yellow,catppuccin-macchiato-green,catppuccin-macchiato-teal,catppuccin-macchiato-sky,catppuccin-macchiato-sapphire,catppuccin-macchiato-blue,catppuccin-macchiato-lavender,catppuccin-mocha-rosewater,catppuccin-mocha-flamingo,catppuccin-mocha-pink,catppuccin-mocha-mauve,catppuccin-mocha-red,catppuccin-mocha-maroon,catppuccin-mocha-peach,catppuccin-mocha-yellow,catppuccin-mocha-green,catppuccin-mocha-teal,catppuccin-mocha-sky,catppuccin-mocha-sapphire,catppuccin-mocha-blue,catppuccin-mocha-lavender";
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

      home-assistant = {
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

      nextcloud = {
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

      nginx = {
        recommendedTlsSettings = true;
        recommendedProxySettings = true;

        virtualHosts = {
          "dar.asherif.xyz" = {
            acmeRoot = null;
          };

          "docs.asherif.xyz" = {
            forceSSL = true;
            enableACME = true;
            acmeRoot = null;

            locations."/" = {
              proxyPass = "http://localhost:28981";
              proxyWebsockets = true;
              extraConfig = "proxy_set_header Host $host;";
            };
          };

          "git.asherif.xyz" = {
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

          "home.asherif.xyz" = {
            forceSSL = true;
            enableACME = true;
            acmeRoot = null;
            locations."/" = {
              proxyPass = "http://localhost:8123";
              proxyWebsockets = true;
            };
          };

          "hub.asherif.xyz" = {
            forceSSL = true;
            enableACME = true;
            acmeRoot = null;
          };
        };

        tailscaleAuth = {
          enable = true;
          virtualHosts = [ "tty.asherif.xyz" ];
          expectedTailnet = "dragon-armadillo.ts.net";
        };
      };

      paperless = {
        enable = true;
        package = pkgs.paperless-ngx.overrideAttrs (old: {
          # Temporary workaround for the slow-write watcher test failure in 3.3.4.
          disabledTests = (old.disabledTests or [ ]) ++ [ "test_handles_slow_write" ];
        });
        environmentFile = "/run/secrets/paperless";

        settings = {
          PAPERLESS_APPS = "allauth.socialaccount.providers.openid_connect";
          PAPERLESS_DISABLE_REGULAR_LOGIN = true;
          PAPERLESS_EMAIL_PARSE_DEFAULT_LAYOUT = 2;
          PAPERLESS_TIME_ZONE = "America/Toronto";
          #PAPERLESS_EMPTY_TRASH_DIR = "../media/trash";
          PAPERLESS_LOGOUT_REDIRECT_URL = "https://accounts.asherif.xyz/application/o/paperless-ngx/end-session/";
          PAPERLESS_OAUTH_CALLBACK_BASE_URL = "https://docs.asherif.xyz";
          PAPERLESS_REDIRECT_LOGIN_TO_SSO = true;
          PAPERLESS_SOCIAL_ACCOUNT_SYNC_GROUPS = true;
          PAPERLESS_DATE_ORDER = "DMY";
          PAPERLESS_SOCIAL_AUTO_SIGNUP = true;
          PAPERLESS_TIKA_ENABLED = true;
          PAPERLESS_URL = "https://docs.asherif.xyz";
          PAPERLESS_USE_X_FORWARD_HOST = true;
          PAPERLESS_USE_X_FORWARD_PORT = true;
        };

        database = {
          createLocally = true;
        };

        exporter = {
          enable = true;
        };
      };

      postgresql = {
        enable = true;
        enableJIT = false;
        package = pkgs.postgresql_16;
        extensions = with pkgs.postgresql16Packages; [ pgvector ];

        ensureDatabases = [
          "hass"
        ];

        ensureUsers = [
          {
            name = "hass";
            ensureDBOwnership = true;
          }
        ];

        settings = {
          shared_preload_libraries = "vector";
        };
      };

      nginx.virtualHosts."searxng.asherif.xyz" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
      };

      searx = {
        enable = true;
        domain = "searxng.asherif.xyz";
        configureNginx = true;
        redisCreateLocally = true;
        environmentFile = "/run/secrets/searxng";

        settings = {
          server = {
            secret_key = "$SECRET_KEY";
            bind_address = "127.0.0.1";
            port = 8880;
          };

          search = {
            safe_search = 0;
            autocomplete = "google";
            languages = [ "en" "fr" "ar" ];
            formats = [ "html" "json" "rss" "csv" ];
          };

          ui = {
            static_use_hash = true;
          };

          outgoing = {
            request_timeout = 5.0;
            max_request_timeout = 10.0;
            useragent_suffix = "";
          };

          default_doi_resolver = "sci-hub.st";

          plugins = {
            searx.plugins.oa_doi_rewrite.SXNGPlugin = {
              active = true;
            };
            searx.plugins.infinite_scroll.SXNGPlugin = {
              active = true;
            };
          };

          engines = [
            # General
            {
              name = "google";
              disabled = false;
            }
            {
              name = "duckduckgo";
              disabled = false;
            }

            # Images
            {
              name = "google images";
              categories = [ "images" ];
            }
            {
              name = "bing images";
              categories = [ "images" ];
            }
            {
              name = "unsplash";
              categories = [ "images" ];
            }
            {
              name = "wikicommons.images";
            }
            {
              name = "public domain image archive";
              disabled = false;
              categories = [ "images" ];
            }

            # Videos
            {
              name = "youtube";
              categories = [ "videos" "music" ];
            }
            {
              name = "google videos";
              categories = [ "videos" ];
            }
            {
              name = "wikicommons.videos";
            }

            # News
            {
              name = "brave.news";
            }
            {
              name = "wikinews";
            }

            # Map
            {
              name = "apple maps";
              disabled = false;
              categories = [ "map" ];
            }
            {
              name = "openstreetmap";
              categories = [ "map" ];
            }
            {
              name = "photon";
              categories = [ "map" ];
            }

            # Music
            {
              name = "bandcamp";
            }
            {
              name = "wikicommons.audio";
            }

            # IT
            {
              name = "stackoverflow";
            }
            {
              name = "askubuntu";
            }
            {
              name = "github";
              categories = [ "it" ];
            }
            {
              name = "arch linux wiki";
              categories = [ "it" ];
            }
            {
              name = "nixos wiki";
              disabled = false;
            }
            {
              name = "gentoo";
            }
            {
              name = "hackernews";
              disabled = false;
              categories = [ "it" ];
            }

            # Science
            {
              name = "arxiv";
              categories = [ "science" ];
            }
            {
              name = "google scholar";
              categories = [ "science" ];
            }
            {
              name = "pubmed";
              categories = [ "science" ];
            }

            # Files
            {
              name = "1337x";
              disabled = false;
              categories = [ "files" ];
            }
            {
              name = "wikicommons.files";
            }
            {
              name = "nyaa";
              disabled = false;
              categories = [ "files" ];
            }
            {
              name = "bt4g";
              categories = [ "files" ];
            }
            {
              name = "annas archive";
              disabled = false;
              categories = [ "files" ];
            }

            # Social media
            {
              name = "reddit";
              disabled = false;
              categories = [ "social media" ];
            }
            {
              name = "pinterest";
              categories = [ "social media" ];
            }
            {
              name = "lemmy communities";
              categories = [ "social media" ];
            }
            {
              name = "lemmy posts";
              categories = [ "social media" ];
            }
            {
              name = "lemmy users";
              categories = [ "social media" ];
            }
            {
              name = "lemmy comments";
              categories = [ "social media" ];
            }
            {
              name = "mastodon users";
              categories = [ "social media" ];
            }
            {
              name = "mastodon hashtags";
              categories = [ "social media" ];
            }

            # Other
            {
              name = "wttr.in";
            }
            {
              name = "steam";
              disabled = false;
            }
            {
              name = "etymonline";
            }
            {
              name = "wiktionary";
            }
            {
              name = "wordnik";
            }
          ];
        };
      };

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
