{
  flake.nixosModules.samba = { config, ... }: {
    services.samba = {
      enable = true;
      openFirewall = true;
      settings = {
        default = {
          "workgroup" = "WORKGROUP";
          "server string" = config.networking.hostName;
          "netbios name" = config.networking.hostName;
          "security" = "user";
          "use sendfile" = "yes";
          "hosts allow" = "192.168.40.100 127.0.0.1 localhost";
          "hosts deny" = "0.0.0.0/0";
          "guest account" = "nobody";
          "map to guest" = "bad user";
        };
        yousof = {
          path = "/data/export/yousof";
          browseable = "yes";
          "read only" = "no";
          "guest ok" = "no";
          "create mask" = "0600";
          "directory mask" = "0700";
          "force user" = "anas";
          "force group" = "anas";
        };
      };
    };
  };
}
