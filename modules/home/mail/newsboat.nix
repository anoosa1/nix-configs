{
  flake.homeModules.newsboat = {
    programs.newsboat = {
      enable = true;
      autoReload = true;
      extraConfig = builtins.readFile ./newsboat.conf;
    };
  };
}
