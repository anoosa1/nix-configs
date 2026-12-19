{ inputs, self, ... }: {
  flake.nixosConfigurations.duhaa = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      duhaa
      anas
      desktop
      nixos
      ssh
    ];
  };

  flake.nixosModules.duhaa = { pkgs, ... }: {
    imports = [
      ./_hardware.nix
      ./_storage.nix
      inputs.disko.nixosModules.disko
      inputs.impermanence.nixosModules.impermanence
      self.nixosModules.nvidia
      self.nixosModules.gaming
    ];

    networking.hostName = "duhaa";
    console.font = "${pkgs.terminus_font}/share/consolefonts/ter-i16n.psf.gz";
    home-manager.users.anas.imports = [ self.homeModules.email ];
    services.flatpak.enable = true;

    environment.systemPackages = [
      pkgs.bluetui
      pkgs.prismlauncher
      pkgs.steam-run
      pkgs.apkgs.stardew-valley
      pkgs.apkgs.discordo
      pkgs.apkgs.wptui
      pkgs.antigravity-acp
      pkgs.apkgs.t3code
      pkgs.steam-tui
      pkgs.steamcmd
      pkgs.vintagestory
    ];
  };
}
