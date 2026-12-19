{ inputs, ... }: {
  flake.nixosModules.nix = { lib, ... }: {
    nixpkgs = {
      hostPlatform = lib.mkDefault "x86_64-linux";
      overlays = [ inputs.apkgs.overlays.default ];
      config = {
        allowUnfree = true;
        permittedInsecurePackages = [ "qutebrowser-3.7.0" ];
      };
    };

    nix = {
      enable = true;

      settings = {
        experimental-features = [ "nix-command" "flakes" ];
        auto-optimise-store = true;
        trusted-users = [ "root" "@wheel" ];
        substituters = [
          "https://cache.nixos.org"
        ];

        trusted-public-keys = [
          # Pixel 6 (oriole): signs the aarch64 packages it builds for its checkpoints
          # (key in /var/lib/pixel6/nix-signing on the phone).
          "oriole-1:TDdZRC9Y5RB379M7YMK0TiLcXsYmob75t/0VJ0wMLxs="
        ];
      };

      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
      };
    };
  };
}
