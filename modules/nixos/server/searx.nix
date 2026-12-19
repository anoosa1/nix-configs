{
  flake.nixosModules.searx = {
    sops.secrets.searxng.owner = "searx";

    services.searx = {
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
          { name = "google"; disabled = false; }
          { name = "duckduckgo"; disabled = false; }

          # Images
          { name = "google images"; categories = [ "images" ]; }
          { name = "bing images"; categories = [ "images" ]; }
          { name = "unsplash"; categories = [ "images" ]; }
          { name = "wikicommons.images"; }
          { name = "public domain image archive"; disabled = false; categories = [ "images" ]; }

          # Videos
          { name = "youtube"; categories = [ "videos" "music" ]; }
          { name = "google videos"; categories = [ "videos" ]; }
          { name = "wikicommons.videos"; }

          # News
          { name = "brave.news"; }
          { name = "wikinews"; }

          # Map
          { name = "apple maps"; disabled = false; categories = [ "map" ]; }
          { name = "openstreetmap"; categories = [ "map" ]; }
          { name = "photon"; categories = [ "map" ]; }

          # Music
          { name = "bandcamp"; }
          { name = "wikicommons.audio"; }

          # IT
          { name = "stackoverflow"; }
          { name = "askubuntu"; }
          { name = "github"; categories = [ "it" ]; }
          { name = "arch linux wiki"; categories = [ "it" ]; }
          { name = "nixos wiki"; disabled = false; }
          { name = "gentoo"; }
          { name = "hackernews"; disabled = false; categories = [ "it" ]; }

          # Science
          { name = "arxiv"; categories = [ "science" ]; }
          { name = "google scholar"; categories = [ "science" ]; }
          { name = "pubmed"; categories = [ "science" ]; }

          # Files
          { name = "1337x"; disabled = false; categories = [ "files" ]; }
          { name = "wikicommons.files"; }
          { name = "nyaa"; disabled = false; categories = [ "files" ]; }
          { name = "bt4g"; categories = [ "files" ]; }
          { name = "annas archive"; disabled = false; categories = [ "files" ]; }

          # Social media
          { name = "reddit"; disabled = false; categories = [ "social media" ]; }
          { name = "pinterest"; categories = [ "social media" ]; }
          { name = "lemmy communities"; categories = [ "social media" ]; }
          { name = "lemmy posts"; categories = [ "social media" ]; }
          { name = "lemmy users"; categories = [ "social media" ]; }
          { name = "lemmy comments"; categories = [ "social media" ]; }
          { name = "mastodon users"; categories = [ "social media" ]; }
          { name = "mastodon hashtags"; categories = [ "social media" ]; }

          # Other
          { name = "wttr.in"; }
          { name = "steam"; disabled = false; }
          { name = "etymonline"; }
          { name = "wiktionary"; }
          { name = "wordnik"; }
        ];
      };
    };

    services.nginx.virtualHosts."searxng.asherif.xyz" = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;
    };
  };
}
