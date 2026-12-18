# modules/pkgs/aview.nix
{ inputs, ... }:
{
  perSystem = { pkgs, lib, ... }: {
    # aview (atk image/document viewer) with its run-time helpers: Ghostscript for
    # PostScript/EPS and imlib2 for formats nothing else reads. Both stay out of the
    # upstream package's closure; this desktop wants them.
    packages.aview = pkgs.symlinkJoin {
      name = "aview";
      paths = [ inputs.atk.packages.${pkgs.stdenv.hostPlatform.system}.aview ];

      nativeBuildInputs = [
        pkgs.makeWrapper
      ];

      postBuild = ''
        wrapProgram $out/bin/aview \
          --suffix PATH : "${lib.makeBinPath [ pkgs.ghostscript_headless ]}" \
          --set-default AVIEW_IMLIB2 "${lib.getLib pkgs.imlib2}/lib/libImlib2.so.1"
      '';

      meta = {
        description = "nsxiv-compatible image and document viewer for Wayland";
        mainProgram = "aview";
        license = lib.licenses.agpl3Plus;
        platforms = lib.platforms.linux;
      };
    };
  };
}
