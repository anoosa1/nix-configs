{
  flake.nixosModules.packages = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.apkgs.comic-code
      pkgs.apkgs.kitty
      pkgs.apkgs.neovim
      pkgs.apkgs.tmux
      pkgs.apkgs.yazi
      pkgs.apkgs.codex
      pkgs.apkgs.claude-code
      pkgs.apkgs.antigravity-cli
      pkgs.git
      pkgs.fastfetch
    ];
  };
}
