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

    apkgs = {
      url = "github:anoosa1/apkgs";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.import-tree.follows = "import-tree";
    };

    # Secrets
    secrets = {
      url = "git+ssh://gitea@git.asherif.xyz/anoosa/secrets.git";
      flake = false;
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } {
    systems = [ ];
    imports = [
      inputs.home-manager.flakeModules.home-manager
      (inputs.import-tree ./modules)
    ];
  };
}
