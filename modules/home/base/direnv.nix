{
  flake.homeModules.direnv = {
    programs.direnv = {
      enable = true;
      enableZshIntegration = true;
      silent = true;

      config = {
        global = {
          disable_stdin = true;
        };

        whitelist = {
          prefex = [
            "/home/anas/docs/code"
          ];
        };
      };

      nix-direnv = {
        enable = true;
      };
    };
  };
}
