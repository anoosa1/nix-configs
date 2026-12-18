# modules/pkgs/atk-greeter.nix
{
  self,
  inputs,
  ...
}:
{
  perSystem = { pkgs, ... }:
    let
      system = pkgs.stdenv.hostPlatform.system;
    in
    {
      # atk-greeter wrapped with this desktop's Comic Code + Noto Arabic default fonts.
      packages.atk-greeter = pkgs.symlinkJoin {
        name = "atk-greeter";
        paths = [ inputs.atk.packages.${system}.atk-greeter ];

        nativeBuildInputs = [
          pkgs.makeWrapper
        ];

        postBuild = ''
          wrapProgram $out/bin/atk-greeter \
            --set-default ATK_LATIN_FONT "${self.packages.${system}.comic-code}/share/fonts/opentype/Comic Code.otf" \
            --set-default ATK_ARABIC_FONT "${pkgs.noto-fonts}/share/fonts/noto/NotoSansArabic.ttf"
        '';

        meta = {
          description = "Wayland login greeter for greetd, built on atk";
          mainProgram = "atk-greeter";
          license = with pkgs.lib.licenses; [
            mit
            asl20
          ];
          platforms = [
            "x86_64-linux"
            "aarch64-linux"
          ];
        };
      };
    };
}
