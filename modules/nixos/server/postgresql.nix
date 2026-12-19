{
  flake.nixosModules.postgresql = { pkgs, ... }: {
    services.postgresql = {
      enable = true;
      enableJIT = false;
      package = pkgs.postgresql_16;
      extensions = with pkgs.postgresql16Packages; [ pgvector ];

      settings = {
        shared_preload_libraries = "vector";
      };
    };
  };
}
