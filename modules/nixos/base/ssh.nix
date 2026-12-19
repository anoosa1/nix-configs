{
  flake.nixosModules.ssh = {
    services.openssh = {
      enable = true;

      # require public key authentication for better security
      settings = {
        PasswordAuthentication = false;
        PermitRootLogin = "no";
        KbdInteractiveAuthentication = false;
        AllowUsers = [ "anas" "gitea" ];
      };
    };
  };
}
