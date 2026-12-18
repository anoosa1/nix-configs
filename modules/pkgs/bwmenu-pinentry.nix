# modules/pkgs/bwmenu-pinentry.nix
{ inputs, ... }:
{
  perSystem = { pkgs, lib, ... }: {
    packages.bwmenu-pinentry = pkgs.stdenvNoCC.mkDerivation {
      pname = "bwmenu-pinentry";
      version = "1.0";

      nativeBuildInputs = [
        pkgs.makeWrapper
      ];

      buildInputs = [
        pkgs.dash
      ];

      src = pkgs.fetchFromGitHub {
        owner = "anoosa1";
        repo = "scripts";
        rev = "23773ea7cb2fad2949df7a90515463d949464d53";
        hash = "sha256-AzA5YUgRvaNdSZEgLO/XlDpC2sXmXyjY+4vWOOquA/k=";
      };

      dontUnpack = true;

      installPhase = ''
        local name="bwmenu-pinentry.sh"

        install -D $src/$name $out/bin/$name

        substituteInPlace $out/bin/$name \
          --replace-warn "/bin/sh" "${pkgs.dash}/bin/dash"

        wrapProgram $out/bin/$name \
          --prefix PATH : "${lib.makeBinPath [ pkgs.dash pkgs.coreutils pkgs.pass inputs.atk.packages.${pkgs.stdenv.hostPlatform.system}.amenu ]}"
      '';

      meta = with lib; {
        description = "rbw pinentry that reads the master password from pass";
        homepage = "https://github.com/anoosa1/scripts";
        mainProgram = "bwmenu-pinentry.sh";
        license = lib.licenses.gpl3;
        platforms = lib.platforms.all;
        maintainers = with maintainers; [ anoosa ];
      };
    };
  };
}
