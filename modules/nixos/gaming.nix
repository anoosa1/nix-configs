{
  flake.nixosModules.gaming = { pkgs, ... }: {
    programs.gamescope.enable = true;
    programs.gamemode = {
      enable = true;
      enableRenice = true;
    };

    programs.steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
    };
    hardware.graphics.enable32Bit = true;
    home-manager.users.anas.home.sessionVariables.PROTONPATH = "${pkgs.proton-ge-bin.steamcompattool}";
  };
}
