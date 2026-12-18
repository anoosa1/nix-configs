# modules/homeModules/awm.nix
#
# User-side awm environment (amenu, atk fonts, and Catppuccin Mocha atk theme).
{
  self,
  inputs,
  ...
}:
{
  flake.homeModules.awm = { config, lib, pkgs, ... }:
    let
      cfg = config.programs.awm;
      system = pkgs.stdenv.hostPlatform.system;
      tomlFormat = pkgs.formats.toml { };
      fontEnv = lib.filterAttrs (_: v: v != null) {
        ATK_LATIN_FONT = if cfg.fontFile != null then toString cfg.fontFile else null;
        ATK_ARABIC_FONT = if cfg.arabicFontFile != null then toString cfg.arabicFontFile else null;
      };
      themeFile = tomlFormat.generate "atk-theme.toml" cfg.theme.settings;
    in
    {
      options.programs.awm = {
        enable = lib.mkEnableOption "user-side awm environment (amenu, atk theme and fonts)";

        enableMenu = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Install amenu for awm keybinds and prompts.";
        };

        fontFile = lib.mkOption {
          type = lib.types.nullOr lib.types.path;
          default = "${self.packages.${system}.comic-code}/share/fonts/opentype/Comic Code.otf";
          description = "Primary Latin font exported via ATK_LATIN_FONT.";
        };

        arabicFontFile = lib.mkOption {
          type = lib.types.nullOr lib.types.path;
          default = "${pkgs.noto-fonts}/share/fonts/noto/NotoSansArabic.ttf";
          description = "Arabic fallback font exported via ATK_ARABIC_FONT.";
        };

        theme = {
          enable = lib.mkOption {
            type = lib.types.bool;
            default = true;
            description = "Write $XDG_CONFIG_HOME/atk/theme.toml for atk apps and amenu.";
          };

          settings = lib.mkOption {
            inherit (tomlFormat) type;
            default = {
              scheme = "dark";
              density = "compact";
              frost = 0;
              seed = self.theme.base08;
              palette = {
                bg = self.theme.base00;
                surface_lowest = "#11111b";
                surface_low = self.theme.base01;
                surface = self.theme.base00;
                surface_high = self.theme.base02;
                surface_elevated = self.theme.base03;
                border = self.theme.base02;
                outline = self.theme.base03;
                outline_variant = self.theme.base02;
                fg = self.theme.base05;
                fg_muted = "#a6adc8";
                accent = self.theme.base08;
                accent_fg = "#11111b";
                primary_container = self.theme.base02;
                on_primary_container = self.theme.base05;
                secondary_container = self.theme.base02;
                on_secondary_container = self.theme.base05;
                ok = self.theme.base0B;
                warn = self.theme.base0A;
                danger = "#f38ba8";
              };
              spacing = {
                radius = 0.0;
                radius_sm = 0.0;
                radius_md = 0.0;
                radius_lg = 0.0;
                radius_xl = 0.0;
                radius_card = 0.0;
                radius_inner = 0.0;
                radius_fab = 0.0;
                radius_fab_pressed = 0.0;
                radius_btn = 0.0;
                radius_btn_pressed = 0.0;
                radius_chip = 0.0;
              };
            };
            description = "Declarative TOML configuration written to $XDG_CONFIG_HOME/atk/theme.toml.";
          };
        };
      };

      config = lib.mkIf cfg.enable {
        home.packages = lib.mkIf cfg.enableMenu [
          inputs.atk.packages.${system}.amenu
        ];

        home.sessionVariables = fontEnv;
        systemd.user.sessionVariables = fontEnv;

        xdg.configFile."atk/theme.toml" = lib.mkIf cfg.theme.enable {
          source = themeFile;
        };
      };
    };
}
