{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.desktop = { lib, pkgs, ... }: {
    imports = [
      self.nixosModules.awm
      self.nixosModules.atk-greeter
    ];

    nixpkgs = {
      overlays = [
        (_final: prev: {
          khal = prev.khal.overrideAttrs {
            # The Sphinx hook reads a string; a structured list drops the man builder.
            sphinxBuilders = "html man";
          };
        })
      ];
    };

    home-manager = {
      users = {
        anas = {
          home = {
            pointerCursor = {
              dotIcons = {
                enable = false;
              };
            };
          };

          imports = [
            self.homeModules.stylix
            self.homeModules.desktop
          ];
        };
      };
    };

    ## boot
    boot = {
      consoleLogLevel = 0;

      loader = {
        timeout = 0;
  
        systemd-boot = {
          enable = true;
          editor = false;
        };
  
        efi = {
          canTouchEfiVariables = true;
        };
      };
  
      plymouth = {
        enable = true;
        theme = "catppuccin-mocha";

        themePackages = [
          ( pkgs.catppuccin-plymouth.override { variant = "mocha"; })
        ];
      };

      kernelParams = [
        "quiet"
        "splash"
        "boot.shell_on_fail"
        "loglevel=3"
        "rd.systemd.show_status=false"
        "rd.udev.log_level=3"
        "udev.log_priority=3"
      ];
    };
  
    ## environment
    environment = {
      pathsToLink = ["/share/applications" "/share/xdg-desktop-portal"];

      # system packages
      systemPackages = [
        pkgs.bibata-cursors
        pkgs.brightnessctl
        pkgs.waylock
      ];
    };

    ## networking
    networking = {
      useDHCP = lib.mkDefault true;
  
      # firewall
      firewall = {
        enable = true;
        allowPing = false;
      };
  
      # networkmanager
      networkmanager = {
        enable = true;
      };
    };
  
    powerManagement = {
      enable = true;
    };
    
    programs = {
      nix-ld.enable = true;

      # dconf D-Bus service: home-manager's `dconf.settings` activation fails without it,
      # which aborts the whole HM activation (new user units never get linked/restarted).
      dconf = {
        enable = true;
      };

      awm = {
        enable = lib.mkDefault true;
      };
    };
    
    ## security
    security = {
      # polkit
      polkit = {
        enable = true;
      };
    
      # rtkit
      rtkit = {
        enable = true;
      };

      pam = {
        services = {
          login = {
            gnupg = {
              enable = true;
              noAutostart = true;
              storeOnly = true;
            };
          };
        };
      };
    };
    
    ## services
    services = {
      accounts-daemon = {
        enable = true;
      };

      gnome.at-spi2-core.enable = true;
      gnome.gnome-keyring.enable = false;

      displayManager = {
        atk-greeter = {
          enable = lib.mkDefault true;

          compositor = {
            name = lib.mkDefault "awm";
          };

          logs = {
            save = lib.mkDefault true;
            path = lib.mkDefault "/tmp/atk-greeter.log";
          };
        };
      };

      # keyd
      keyd = {
        enable = true;
    
        keyboards = {
          default = {
            ids = [ "*" ];
            settings = {
              main = {
                capslock = "overload(control, esc)";
              };
            };
          };
        };
      };

      # pipewire
      pipewire = {
        enable = true;
    
        alsa = {
          enable = true;
          support32Bit = true;
        };
    
        pulse = {
          enable = true;
        };
    
        wireplumber = {
          enable = true;
        };
      };

      upower = {
        enable = true;
      };
    };
  };

  flake.homeModules.desktop = { config, lib, pkgs, ... }: {
    imports = [
      self.homeModules.ashell
      self.homeModules.awm
    ];

    home.packages = with pkgs; [
      self.packages.${pkgs.stdenv.hostPlatform.system}.handler
      self.packages.${pkgs.stdenv.hostPlatform.system}.bwmenu
      self.packages.${pkgs.stdenv.hostPlatform.system}.aview
      #logseq
      bemenu
      gamescope
      keyutils
      libnotify
      mpv
      pulsemixer
      rbw
      steamguard-cli
      wl-clipboard
      wtype
    ];

    dconf.settings = {
      "org/a11y/Status".IsEnabled = true;
      "org/gnome/desktop/interface".toolkit-accessibility = true;
    };

    services = {
      pass-secret-service = {
        enable = true;
        storePath = "${config.xdg.dataHome}/passwords";
      };
    };

    programs = {
      ashell = {
        enable = lib.mkDefault true;
      };

      awm = {
        enable = lib.mkDefault true;
      };

      password-store = {
        enable = true;
        package = pkgs.pass-wayland.withExtensions (ext: with ext; [ pass-otp pass-import pass-genphrase ]);

        settings = {
          PASSWORD_STORE_DIR = "${config.xdg.dataHome}/passwords";
          PASSWORD_STORE_CLIP_TIME = "10";
        };
      };

      rbw = {
        enable = true;

        settings = {
          email = "anas@asherif.xyz";
          base_url = "https://passwords.asherif.xyz";
          pinentry = self.packages.${pkgs.stdenv.hostPlatform.system}.bwmenu-pinentry;
        };
      };

      qutebrowser = {
        enable = true;

        quickmarks = {
          s = "https://search.nixos.org/";
          d = "https://dar.asherif.xyz/";
          g = "https://git.asherif.xyz/";
        };

        searchEngines = {
          DEFAULT = "https://www.google.com/search?hl=en&q={}";
        };

        keyBindings.normal = {
          ",b" = "spawn --userscript qute-bitwarden";
          ",u" = "spawn --userscript qute-bitwarden --username-only";
          ",p" = "spawn --userscript qute-bitwarden --password-only";
          ",t" = "spawn --userscript qute-bitwarden --totp-only";
        };

        extraConfig = ''
          palette = {
            "rosewater": "#f5e0dc",
            "flamingo": "#f2cdcd",
            "pink": "#f5c2e7",
            "mauve": "#cba6f7",
            "red": "#f38ba8",
            "maroon": "#eba0ac",
            "peach": "#fab387",
            "yellow": "#f9e2af",
            "green": "#a6e3a1",
            "teal": "#94e2d5",
            "sky": "#89dceb",
            "sapphire": "#74c7ec",
            "blue": "#89b4fa",
            "lavender": "#b4befe",
            "text": "#cdd6f4",
            "subtext1": "#bac2de",
            "subtext0": "#a6adc8",
            "overlay2": "#9399b2",
            "overlay1": "#7f849c",
            "overlay0": "#6c7086",
            "surface2": "#585b70",
            "surface1": "#45475a",
            "surface0": "#313244",
            "base": "#1e1e2e",
            "mantle": "#181825",
            "crust": "#11111b",
          }

          c.colors.completion.category.bg = "${self.theme.base00}"
          c.colors.completion.category.border.bottom = "${self.theme.base01}"
          c.colors.completion.category.border.top = palette["overlay2"]
          c.colors.completion.category.fg = "${self.theme.base0B}"
          c.colors.completion.even.bg = "${self.theme.base01}"
          c.colors.completion.odd.bg = c.colors.completion.even.bg
          c.colors.completion.fg = palette["subtext0"]
          c.colors.completion.item.selected.bg = "${self.theme.base04}"
          c.colors.completion.item.selected.border.bottom = "${self.theme.base04}"
          c.colors.completion.item.selected.border.top = "${self.theme.base04}"
          c.colors.completion.item.selected.fg = "${self.theme.base05}"
          c.colors.completion.item.selected.match.fg = "${self.theme.base06}"
          c.colors.completion.match.fg = "${self.theme.base05}"
          c.colors.completion.scrollbar.bg = palette["crust"]
          c.colors.completion.scrollbar.fg = "${self.theme.base04}"
          c.colors.downloads.bar.bg = "${self.theme.base00}"
          c.colors.downloads.error.bg = "${self.theme.base00}"
          c.colors.downloads.start.bg = "${self.theme.base00}"
          c.colors.downloads.stop.bg = "${self.theme.base00}"
          c.colors.downloads.error.fg = palette["red"]
          c.colors.downloads.start.fg = "${self.theme.base0D}"
          c.colors.downloads.stop.fg = "${self.theme.base0B}"
          c.colors.downloads.system.fg = "none"
          c.colors.downloads.system.bg = "none"
          c.colors.hints.bg = "${self.theme.base09}"
          c.colors.hints.fg = "${self.theme.base01}"
          c.hints.border = "1px solid " + "${self.theme.base01}"
          c.colors.hints.match.fg = palette["subtext1"]
          c.colors.keyhint.bg = "${self.theme.base01}"
          c.colors.keyhint.fg = "${self.theme.base05}"
          c.colors.keyhint.suffix.fg = palette["subtext1"]
          c.colors.messages.error.bg = palette["overlay0"]
          c.colors.messages.info.bg = palette["overlay0"]
          c.colors.messages.warning.bg = palette["overlay0"]
          c.colors.messages.error.border = "${self.theme.base01}"
          c.colors.messages.info.border = "${self.theme.base01}"
          c.colors.messages.warning.border = "${self.theme.base01}"
          c.colors.messages.error.fg = palette["red"]
          c.colors.messages.info.fg = "${self.theme.base05}"
          c.colors.messages.warning.fg = "${self.theme.base09}"
          c.colors.prompts.bg = "${self.theme.base01}"
          c.colors.prompts.border = "1px solid " + palette["overlay0"]
          c.colors.prompts.fg = "${self.theme.base05}"
          c.colors.prompts.selected.bg = "${self.theme.base04}"
          c.colors.prompts.selected.fg = "${self.theme.base06}"
          c.colors.statusbar.normal.bg = "${self.theme.base00}"
          c.colors.statusbar.insert.bg = palette["crust"]
          c.colors.statusbar.command.bg = "${self.theme.base00}"
          c.colors.statusbar.caret.bg = "${self.theme.base00}"
          c.colors.statusbar.caret.selection.bg = "${self.theme.base00}"
          c.colors.statusbar.progress.bg = "${self.theme.base00}"
          c.colors.statusbar.passthrough.bg = "${self.theme.base00}"
          c.colors.statusbar.normal.fg = "${self.theme.base05}"
          c.colors.statusbar.insert.fg = "${self.theme.base06}"
          c.colors.statusbar.command.fg = "${self.theme.base05}"
          c.colors.statusbar.passthrough.fg = "${self.theme.base09}"
          c.colors.statusbar.caret.fg = "${self.theme.base09}"
          c.colors.statusbar.caret.selection.fg = "${self.theme.base09}"
          c.colors.statusbar.url.error.fg = palette["red"]
          c.colors.statusbar.url.fg = "${self.theme.base05}"
          c.colors.statusbar.url.hover.fg = palette["sky"]
          c.colors.statusbar.url.success.http.fg = "${self.theme.base0C}"
          c.colors.statusbar.url.success.https.fg = "${self.theme.base0B}"
          c.colors.statusbar.url.warn.fg = "${self.theme.base0A}"
          c.colors.statusbar.private.bg = "${self.theme.base01}"
          c.colors.statusbar.private.fg = palette["subtext1"]
          c.colors.statusbar.command.private.bg = "${self.theme.base00}"
          c.colors.statusbar.command.private.fg = palette["subtext1"]
          c.colors.tabs.bar.bg = palette["crust"]
          c.colors.tabs.even.bg = "${self.theme.base04}"
          c.colors.tabs.odd.bg = "${self.theme.base03}"
          c.colors.tabs.even.fg = palette["overlay2"]
          c.colors.tabs.odd.fg = palette["overlay2"]
          c.colors.tabs.indicator.error = palette["red"]
          ## Color gradient interpolation system for the tab indicator.
          ## Valid values:
          ##	 - rgb: Interpolate in the RGB color system.
          ##	 - hsv: Interpolate in the HSV color system.
          ##	 - hsl: Interpolate in the HSL color system.
          ##	 - none: Don't show a gradient.
          c.colors.tabs.indicator.system = "none"
          c.colors.tabs.selected.even.bg = "${self.theme.base00}"
          c.colors.tabs.selected.odd.bg = "${self.theme.base00}"
          c.colors.tabs.selected.even.fg = "${self.theme.base05}"
          c.colors.tabs.selected.odd.fg = "${self.theme.base05}"
          c.colors.contextmenu.menu.bg = "${self.theme.base00}"
          c.colors.contextmenu.menu.fg = "${self.theme.base05}"
          c.colors.contextmenu.disabled.bg = "${self.theme.base01}"
          c.colors.contextmenu.disabled.fg = palette["overlay0"]
          c.colors.contextmenu.selected.bg = palette["overlay0"]
          c.colors.contextmenu.selected.fg = "${self.theme.base06}"
        '';
      };
    };
  };
}
