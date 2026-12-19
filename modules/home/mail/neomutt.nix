{
  flake.homeModules.neomutt = { ... }: let
    bind = map: key: action: { inherit map key action; };
    index = bind [ "index" ];
    pager = bind [ "pager" ];
    both = bind [ "index" "pager" ];

    folderMacros = key: folder: [
      (both "g${key}" "<change-folder>=${folder}<enter>")
      (both "M${key}" ";<save-message>=${folder}<enter>")
      (both "C${key}" ";<copy-message>=${folder}<enter>")
    ];
  in {
    programs.neomutt = {
      enable = true;
      sort = "reverse-date";
      unmailboxes = true;

      sidebar = {
        enable = true;
        width = 20;
        shortPath = true;
        format = "%D%?F? [%F]?%* %?N?%N/? %?S?%S?";
      };

      extraConfig = builtins.readFile ./neomutt.conf;

      binds = [
        (both "i" "noop")
        (both "g" "noop")
        (index "\\Cf" "noop")
        (both "M" "noop")
        (both "C" "noop")

        (index "gg" "first-entry")
        (index "j" "next-entry")
        (index "k" "previous-entry")
        (bind [ "attach" ] "<return>" "view-mailcap")
        (bind [ "attach" ] "l" "view-mailcap")
        (bind [ "editor" ] "<space>" "noop")
        (index "G" "last-entry")
        (bind [ "pager" "attach" ] "h" "exit")
        (pager "j" "next-line")
        (pager "k" "previous-line")
        (pager "l" "view-attachments")

        (index "D" "delete-message")
        (index "U" "undelete-message")
        (index "L" "limit")
        (index "h" "noop")
        (index "l" "display-message")
        (bind [ "index" "query" ] "<space>" "tag-entry")
        (bind [ "browser" ] "h" "goto-parent")

        (both "H" "view-raw-message")
        (bind [ "browser" ] "l" "select-entry")
        (bind [ "browser" ] "gg" "top-page")
        (bind [ "browser" ] "G" "bottom-page")
        (pager "gg" "top")
        (pager "G" "bottom")

        (bind [ "index" "pager" "browser" ] "d" "half-down")
        (bind [ "index" "pager" "browser" ] "u" "half-up")
        (both "S" "sync-mailbox")
        (both "R" "group-reply")
        (index "\\031" "previous-undeleted")
        (index "\\005" "next-undeleted")
        (pager "\\031" "previous-line")
        (pager "\\005" "next-line")

        (bind [ "editor" ] "<Tab>" "complete-query")

        (both "\\Ck" "sidebar-prev")
        (both "\\Cj" "sidebar-next")
        (both "\\Co" "sidebar-open")
        (both "\\Cp" "sidebar-prev-new")
        (both "\\Cn" "sidebar-next-new")
        (both "B" "sidebar-toggle-visible")
      ];

      macros =
        folderMacros "i" "Inbox"
        ++ folderMacros "d" "Drafts"
        ++ folderMacros "j" "Junk"
        ++ folderMacros "t" "Trash"
        ++ folderMacros "s" "Sent"
        ++ folderMacros "a" "Archive";
    };
  };
}
