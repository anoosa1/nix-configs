# modules/pkgs/handler.nix
{
  perSystem = { pkgs, lib, ... }: {
    packages.handler = pkgs.stdenvNoCC.mkDerivation {
      pname = "handler";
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
        local name="handler.sh"

        install -D $src/$name $out/bin/$name

        substituteInPlace $out/bin/$name \
          --replace-warn "/bin/sh" "${pkgs.dash}/bin/dash"

        wrapProgram $out/bin/$name \
          --prefix PATH : "${lib.makeBinPath [ pkgs.dash pkgs.yt-dlp pkgs.libnotify pkgs.wl-clipboard pkgs.curlMinimal pkgs.mpv pkgs.imv pkgs.elinks pkgs.zathura pkgs.ts ]}"
      '';

      meta = with lib; {
        description = "Queue and download";
        homepage = "https://github.com/anoosa1/scripts";
        license = lib.licenses.gpl3;
        platforms = lib.platforms.all;
        maintainers = with maintainers; [ anoosa ];
      };
    };
  };
}
