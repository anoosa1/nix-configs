{
  flake.homeModules.mail-sync = { pkgs, ... }: {
    programs = {
      mbsync = {
        enable = true;
        package = pkgs.isync.override { withCyrusSaslXoauth2 = true; };
      };

      msmtp.enable = true;

      notmuch = {
        enable = true;
        new.tags = [ "new" "unread" "inbox" ];

        hooks.postNew = ''
          COUNT=$(notmuch count tag:new)
          if [ "$COUNT" -gt 0 ]; then
            notify-send "New Mail" "You have $COUNT new messages."
          fi
        '';
      };
    };

    services.mbsync = {
      enable = true;
      postExec = ''
        notmuch new
      '';
    };
  };
}
