# modules/nixosModules/atk-greeter.nix
#
# atk-greeter display manager (greetd) defaults aligned with the Catppuccin Mocha
# square-edged desktop theme.
{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.atk-greeter = { lib, pkgs, ... }:
    let
      system = pkgs.stdenv.hostPlatform.system;
    in
    {
      imports = [
        inputs.atk.nixosModules.atk-greeter
      ];

      services.displayManager.atk-greeter = {
        package = lib.mkDefault self.packages.${system}.atk-greeter;
        compositor.name = lib.mkDefault "awm";
        fontFile = lib.mkDefault "${self.packages.${system}.comic-code}/share/fonts/opentype/Comic Code.otf";
        arabicFontFile = lib.mkDefault "${pkgs.noto-fonts}/share/fonts/noto/NotoSansArabic.ttf";
        wallpaper = lib.mkDefault "/home/anas/pics/saved pics/wallpapers/catppuccin/wheat.png";

        themeSettings = {
          scheme = lib.mkDefault "dark";
          density = lib.mkDefault "compact";
          frost = lib.mkDefault 0;
          seed = lib.mkDefault self.theme.base08;
          palette = {
            bg = lib.mkDefault self.theme.base00;
            surface_lowest = lib.mkDefault "#11111b";
            surface_low = lib.mkDefault self.theme.base01;
            surface = lib.mkDefault self.theme.base00;
            surface_high = lib.mkDefault self.theme.base02;
            surface_elevated = lib.mkDefault self.theme.base03;
            border = lib.mkDefault self.theme.base02;
            outline = lib.mkDefault self.theme.base03;
            outline_variant = lib.mkDefault self.theme.base02;
            fg = lib.mkDefault self.theme.base05;
            fg_muted = lib.mkDefault "#a6adc8";
            accent = lib.mkDefault self.theme.base08;
            accent_fg = lib.mkDefault "#11111b";
            primary_container = lib.mkDefault self.theme.base02;
            on_primary_container = lib.mkDefault self.theme.base05;
            secondary_container = lib.mkDefault self.theme.base02;
            on_secondary_container = lib.mkDefault self.theme.base05;
            ok = lib.mkDefault self.theme.base0B;
            warn = lib.mkDefault self.theme.base0A;
            danger = lib.mkDefault "#f38ba8";
          };
          spacing = {
            radius = lib.mkDefault 0.0;
          };
        };

        settings = {
          use_24h_clock = lib.mkDefault true;
          show_seconds = lib.mkDefault true;
          remember_last_user = lib.mkDefault true;
          remember_last_session = lib.mkDefault true;
          show_power_actions = lib.mkDefault true;
        };
      };
    };
}
