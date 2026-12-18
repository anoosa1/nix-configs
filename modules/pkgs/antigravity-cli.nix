{
  perSystem = { pkgs, ... }: let
    system = pkgs.stdenv.hostPlatform.system;

    sources = {
      x86_64-linux = {
        archive = "agy_cli_linux_x64.tar.gz";
        hash = "sha256-4n6+UEng3THV1zQKwCN14VysyJLoeQUDQ60kRv+zWls=";
      };
      aarch64-linux = {
        archive = "agy_cli_linux_arm64.tar.gz";
        hash = "sha256-1tK4hJPm4ChU2keLIVzR3Zj9jPmFtr43gp2srepP/Ac=";
      };
      aarch64-darwin = {
        archive = "agy_cli_mac_arm64.tar.gz";
        hash = "sha256-lNTEdVye264/66j308eydk5rI5Mm77BHeyhAdjXJ52Q=";
      };
    };
    source = sources.${system} or (throw "Antigravity CLI is unsupported on ${system}");
  in {
    packages.antigravity-cli = pkgs.antigravity-cli.overrideAttrs (finalAttrs: prev: {
      version = "1.5.32";
      src = pkgs.fetchurl {
        url = "https://github.com/google-antigravity/antigravity-cli/releases/download/${finalAttrs.version}/${source.archive}";
        inherit (source) hash;
      };

      passthru = builtins.removeAttrs (prev.passthru or {}) [ "wholeVersion" "updateScript" ];
    });
  };
}
