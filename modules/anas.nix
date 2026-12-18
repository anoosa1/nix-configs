{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.anas = { pkgs, ... }: {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;

      users = {
        anas = {
          imports = [
            self.homeModules.home
            self.homeModules.anas
            self.homeModules.ssh
          ];
        };
      };
    };

    users = {
      users = {
        anas = {
          isNormalUser = true;
          linger = true;
          group = "anas";
          description = "Anas";
          extraGroups = [ "wheel" "audio" "immich" ];
          openssh = {
            authorizedPrincipals = [
              "anas@astra"
              "anas@aurora"
              "anas@apollo"
            ];

            authorizedKeys = {
              keys = [
                "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHhK2hN/aKRr12GA6dklSQbL+jG5iQ9OuvXzprvzfGc8 anas@apollo"
              ];
            };
          };
        };
      };

      groups = {
        anas = {
          gid = 1000;
        };
      };
    };
  };

  flake.homeModules.anas = { config, pkgs, ... }: {
    home = {
      username = "anas";
      homeDirectory = "/home/anas";
      preferXdgDirectories = true;

      sessionPath = [
        "$HOME/.local/bin"
      ];

      sessionVariables = {
        TERMINAL = "kitty";
        BROWSER = "qutebrowser";
        EDITOR = "nvim";

        __GL_SHADER_DISK_CACHE_PATH = "/tmp";
        QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
        CUDA_CACHE_PATH = "$XDG_CACHE_HOME/nv";
        ELINKS_CONFDIR = "$XDG_CONFIG_HOME/elinks";
        INPUTRC = "$XDG_CONFIG_HOME/sh/inputrc";
        MAIL = "$HOME/.local/var/mail";
        PYTHONPYCACHEPREFIX = "$XDG_CACHE_HOME/python";
        PYTHONUSERBASE = "$XDG_DATA_HOME/python";
        SSH_HOME = "$XDG_CONFIG_HOME/ssh";
        STARSHIP_CACHE = "$XDG_CACHE_HOME/starship";
        WINEPREFIX = "$XDG_DATA_HOME/wineprefixes/default";

        _JAVA_AWT_WM_NONREPARENTING = "1";
        _JAVA_OPTIONS = "-Djava.util.prefs.userRoot=\"$XDG_CONFIG_HOME/java\"";
        PASH_DIR = "$XDG_DATA_HOME/passwords";
        AWT_TOOLKIT = "MToolkit wmname LG3D";
        NIXOS_OZONE_WL = "1";
        SUDO_ASKPASS = "$HOME/.local/bin/dmenupass.sh";
        WINIT_X11_SCALE_FACTOR = "1.0";
      };

      shell = {
        enableZshIntegration = true;
      };

      shellAliases = {
        mount = "sudo mount";
        umount = "sudo umount";

        cp = "cp -iv";
        mv = "mv -iv";
        rm = "rm -vI";
        lf = "yazi";
        rsync = "rsync -vrPlu";
        mkd = "mkdir -pv";
        yt = "yt-dlp --embed-metadata -i";
        yta = "yt -x -f bestaudio/best";
        ytt = "yt --skip-download --write-thumbnail";
        man = "batman";
        cat = "bat";

        ls = "eza -a --icons --color=always --group-directories-first";
        ll = "eza -lahHmgb --icons --color=always --group-directories-first";
        lt = "eza -aT --icons --color=always --group-directories-first";
        grep = "grep --color=auto";
        diff = "diff --color=auto";
        ccat = "highlight --out-format=ansi";
        ip = "ip -color=auto";

        s = "systemctl";
        j = "journalctl";
        u = "sudo nixos-rebuild switch --flake .";
        "..." = "cd ../..";

        weath = "less -S $XDG_CACHE_HOME/weatherreport";
        se = "se.sh";
        abook = "abook -C .local/etc/abook/abook.conf -f .local/share/abook/addressook";

        z = "zathura";
        e = "nvim";
        k = "pkill";
        g = "git";
      };
    };

    gtk = {
      gtk2 = {
        configLocation = "${config.xdg.configHome}/gtk-2.0/gtkrc";
      };
    };

    xresources = {
      path = "${config.xdg.configHome}/Xresources";
    };

    xdg = {
      cacheHome = "${config.home.homeDirectory}/.local/var/cache";
      configHome = "${config.home.homeDirectory}/.local/etc";
      stateHome = "${config.home.homeDirectory}/.local/var/state";
      dataHome = "${config.home.homeDirectory}/.local/share";

      configFile."pam-gnupg".text = ''
        ${config.xdg.dataHome}/gnupg
        747A44E46090994046AC67263B6DE63E45837BA9
      '';

      userDirs = {
        enable = true;
        createDirectories = false;
        setSessionVariables = false;
        desktop = "${config.home.homeDirectory}/desktop";
        documents = "${config.home.homeDirectory}/docs";
        download = "${config.home.homeDirectory}/dls";
        music = "${config.home.homeDirectory}/audio";
        pictures = "${config.home.homeDirectory}/pics";
        videos = "${config.home.homeDirectory}/vids";
        publicShare = "${config.xdg.userDirs.documents}/public";
        templates = "${config.xdg.userDirs.documents}/templates";
      };

      portal = {
        enable = true;
        xdgOpenUsePortal = true;
        # amenu for the dialogs it implements, gtk for everything else.
        config.common = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.FileChooser" = [ "amenu" ];
          "org.freedesktop.impl.portal.AppChooser" = [ "amenu" ];
          "org.freedesktop.impl.portal.Access" = [ "amenu" ];
        };

        extraPortals = [
          inputs.atk.packages.${pkgs.stdenv.hostPlatform.system}.amenu-portal
          pkgs.xdg-desktop-portal-gtk
        ];
      };
    };
  };
}
