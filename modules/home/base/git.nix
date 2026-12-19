{
  flake.homeModules.git = { pkgs, ... }: {
    programs.git = {
      enable = true;

      settings = {
        aliases = {
          co = "checkout";
          c = "commit -a";
          a = "add -A";
          p = "push";
        };

        credential = {
          helper = "${pkgs.pass-git-helper}/bin/pass-git-helper";
        };

        user = {
          name = "Anas";
          email = "anas@asherif.xyz";
        };
      };

      signing = {
        format = "ssh";
        signByDefault = true;
        key = "~/.local/etc/ssh/id_ed25519.pub";
      };

      lfs = {
        enable = true;
      };
    };

    xdg.configFile."pass-git-helper/git-pass-mapping.ini".text = ''
      [github.com]
      target=dev/github

      [dar.asherif.xyz]
      target=git-dar
    '';
  };
}
