# modules/pkgs/define.nix
{
  perSystem = { pkgs, lib, ... }: {
    packages.define = pkgs.stdenvNoCC.mkDerivation {
      pname = "define";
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
        local name="define.sh"

        install -D $src/$name $out/bin/$name

        substituteInPlace $out/bin/$name \
          --replace-warn "/bin/sh" "${pkgs.dash}/bin/dash"

        wrapProgram $out/bin/$name \
          --prefix PATH : "${lib.makeBinPath [ pkgs.dash pkgs.libnotify pkgs.wl-clipboard pkgs.jq pkgs.curl ]}"
      '';

      meta = with lib; {
        description = "Define words";
        homepage = "https://github.com/anoosa1/scripts";
        mainProgram = "define.sh";
        license = lib.licenses.gpl3;
        platforms = lib.platforms.all;
        maintainers = with maintainers; [ anoosa ];
      };
    };
  };
}
