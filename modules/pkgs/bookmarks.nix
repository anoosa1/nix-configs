# modules/pkgs/bookmarks.nix
{
  perSystem = { pkgs, lib, ... }: {
    packages.bookmarks = pkgs.stdenvNoCC.mkDerivation {
      pname = "bookmarks";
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
        local name="bookmarks.sh"

        install -D $src/$name $out/bin/$name

        substituteInPlace $out/bin/$name \
          --replace-warn "/bin/sh" "${pkgs.dash}/bin/dash"

        wrapProgram $out/bin/$name \
          --prefix PATH : "${lib.makeBinPath [ pkgs.dash pkgs.libnotify pkgs.wl-clipboard pkgs.bemenu ]}"
      '';

      meta = with lib; {
        description = "Bookmark stuff with bemenu";
        homepage = "https://github.com/anoosa1/scripts";
        mainProgram = "bookmarks.sh";
        license = lib.licenses.gpl3;
        platforms = lib.platforms.all;
        maintainers = with maintainers; [ anoosa ];
      };
    };
  };
}
