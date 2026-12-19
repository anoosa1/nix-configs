{
  flake.nixosModules.duhaa-builder = {
    nix = {
      distributedBuilds = true;
      settings.builders-use-substitutes = true;
      buildMachines = [
        {
          hostName = "duhaa";
          sshUser = "anas";
          sshKey = "/home/anas/.local/etc/ssh/id_ed25519";
          systems = [ "x86_64-linux" ];
          protocol = "ssh-ng";
          maxJobs = 8;
          speedFactor = 4;
          supportedFeatures = [ "nixos-test" "benchmark" "big-parallel" "kvm" ];
        }
      ];
    };

    programs.ssh = {
      knownHosts.duhaa = {
        hostNames = [ "duhaa" "duhaa.dragon-armadillo.ts.net" ];
        publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB00e50P8Y689Hw2tBsC8vEe1XhQG6FrEP1HBBqxNGvS";
      };
      extraConfig = ''
        Host duhaa
          ConnectTimeout 5
      '';
    };
  };
}
