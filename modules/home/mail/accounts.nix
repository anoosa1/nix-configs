{
  flake.homeModules.mail-accounts = { lib, ... }: let
    outlook = "anas_sherif1@outlook.com";
    waifu = "anas@waifu.club";
    folders = [ "Archive" "Drafts" "Inbox" "Junk" "Sent" ];

    account = address: mailboxes: lib.recursiveUpdate {
      inherit address;
      userName = address;
      realName = "Anas";

      signature = {
        text = "Anas";
        showSignature = "append";
      };

      mbsync = {
        enable = true;
        create = "maildir";
        expunge = "maildir";
      };

      msmtp.enable = true;

      neomutt = {
        enable = true;
        mailboxName = "Inbox";
        extraMailboxes = builtins.filter (name: name != "Inbox") mailboxes;
        extraConfig = ''
          macro index,pager i2 '<sync-mailbox><enter-command>source ~/.local/etc/neomutt/${waifu}<enter><change-folder>!<enter>'
          macro index,pager i1 '<sync-mailbox><enter-command>source ~/.local/etc/neomutt/${outlook}<enter><change-folder>!<enter>'
        '';
      };

      notmuch = {
        enable = true;
        neomutt = {
          enable = true;
          virtualMailboxes = map (name: {
            inherit name;
            query = if name == "Inbox"
              then "path:${address}/Inbox/**"
              else "folder:${address}/${name}";
          }) mailboxes;
        };
      };
    };
  in {
    accounts.email = {
      maildirBasePath = ".local/var/mail";

      accounts.${outlook} = account outlook folders {
        primary = true;
        passwordCommand = "mutt_oauth2.py ~/.local/share/passwords/outlook.com.gpg";
        imap.host = "outlook.office365.com";
        smtp = {
          host = "smtp-mail.outlook.com";
          port = 587;
          tls.useStartTls = true;
        };
        mbsync.extraConfig.remote.UseNamespace = "no";
      };

      accounts.${waifu} = account waifu (folders ++ [ "Trash" ]) {
        passwordCommand = "pass mail.cock.li";
        imap.host = "mail.cock.li";
        smtp.host = "mail.cock.li";
      };
    };
  };
}
