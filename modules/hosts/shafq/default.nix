{ inputs, self, ... }: {
  flake.nixosConfigurations.shafq = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      shafq
      anas
      desktop
      nixos
      ssh
    ];
  };

  flake.nixosModules.shafq = { pkgs, ... }: {
    imports = [
      ./_hardware.nix
      self.nixosModules.duhaa-builder
    ];

    networking.hostName = "shafq";
    console.font = "${pkgs.terminus_font}/share/consolefonts/ter-i32n.psf.gz";
    programs.awm.enable = true;
  };
}
