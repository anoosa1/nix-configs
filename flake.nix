{
  description = "Flake for my home-manager and computer configurations";

  inputs = {
    # nixpkgs
    nixpkgs = {
      url = "github:nixos/nixpkgs/nixos-unstable";
    };

    # import-tree
    import-tree = {
      url = "github:vic/import-tree";
    };

    # nvf
    nvf = {
      url = "github:notashelf/nvf";
    };

    # wrappers
    wrappers = {
      url = "github:BirdeeHub/nix-wrapper-modules";
    
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };

    # disko
    disko = {
      url = "github:nix-community/disko";

      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };

    # impermanence
    impermanence = {
      url = "github:nix-community/impermanence";
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };

        home-manager = {
          follows = "home-manager";
        };
      };
    };

    # flake-parts
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };

    # home-manager
    home-manager = {
      url = "github:nix-community/home-manager/master";

      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };

    # sops-nix
    sops-nix = {
      url = "github:Mic92/sops-nix";

      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };

    # rust-overlay
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # stylix
    stylix = {
      url = "github:danth/stylix";
    };

    # nix-minecraft
    nix-minecraft = {
      url = "github:Infinidoge/nix-minecraft";
    };

    ## Personal flakes
    # Dar personal cloud
    dar = {
      # Keep Dar's pinned nixpkgs: its npm build crashes with our newer version.
      url = "github:anoosa1/dar";
    };

    # awm Wayland compositor
    awm = {
      url = "git+file:///home/anas/.t3/projects/awm";
      flake = false;
    };

    # atk UI toolkit (amenu, amenu-pinentry, amenu-portal)
    atk = {
      url = "git+file:///home/anas/.t3/projects/atk";

      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };

    # ashell Wayland desktop & mobile shell
    ashell = {
      url = "git+file:///home/anas/.t3/projects/ashell";

      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };

        atk = {
          follows = "atk";
        };
      };
    };

    # Secrets
    secrets = {
      url = "git+ssh://gitea@git.asherif.xyz/anoosa/secrets.git";
      flake = false;
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } {
    perSystem = { pkgs, system, ... }: {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        overlays = [
          inputs.rust-overlay.overlays.default
        ];
        config.allowUnfree = true;
      };

      wrappers.pkgs = pkgs; # choose a different `pkgs`
      wrappers.control_type = "exclude"; # | "build" (default: "exclude")
    };
    systems = inputs.nixpkgs.lib.platforms.all;
    imports = [ inputs.wrappers.flakeModules.wrappers (inputs.import-tree ./modules) ];
  };
}
