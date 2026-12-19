{ self, ... }: {
  flake.homeModules.qutebrowser = {
    programs.qutebrowser = {
      enable = true;

      quickmarks = {
        s = "https://search.nixos.org/";
        d = "https://dar.asherif.xyz/";
        g = "https://git.asherif.xyz/";
      };

      searchEngines = {
        DEFAULT = "https://www.google.com/search?hl=en&q={}";
      };

      keyBindings.normal = {
        ",b" = "spawn --userscript qute-bitwarden";
        ",u" = "spawn --userscript qute-bitwarden --username-only";
        ",p" = "spawn --userscript qute-bitwarden --password-only";
        ",t" = "spawn --userscript qute-bitwarden --totp-only";
      };

      extraConfig = ''
        palette = {
          "rosewater": "#f5e0dc",
          "flamingo": "#f2cdcd",
          "pink": "#f5c2e7",
          "mauve": "#cba6f7",
          "red": "#f38ba8",
          "maroon": "#eba0ac",
          "peach": "#fab387",
          "yellow": "#f9e2af",
          "green": "#a6e3a1",
          "teal": "#94e2d5",
          "sky": "#89dceb",
          "sapphire": "#74c7ec",
          "blue": "#89b4fa",
          "lavender": "#b4befe",
          "text": "#cdd6f4",
          "subtext1": "#bac2de",
          "subtext0": "#a6adc8",
          "overlay2": "#9399b2",
          "overlay1": "#7f849c",
          "overlay0": "#6c7086",
          "surface2": "#585b70",
          "surface1": "#45475a",
          "surface0": "#313244",
          "base": "#1e1e2e",
          "mantle": "#181825",
          "crust": "#11111b",
        }

        c.colors.completion.category.bg = "${self.theme.base00}"
        c.colors.completion.category.border.bottom = "${self.theme.base01}"
        c.colors.completion.category.border.top = palette["overlay2"]
        c.colors.completion.category.fg = "${self.theme.base0B}"
        c.colors.completion.even.bg = "${self.theme.base01}"
        c.colors.completion.odd.bg = c.colors.completion.even.bg
        c.colors.completion.fg = palette["subtext0"]
        c.colors.completion.item.selected.bg = "${self.theme.base04}"
        c.colors.completion.item.selected.border.bottom = "${self.theme.base04}"
        c.colors.completion.item.selected.border.top = "${self.theme.base04}"
        c.colors.completion.item.selected.fg = "${self.theme.base05}"
        c.colors.completion.item.selected.match.fg = "${self.theme.base06}"
        c.colors.completion.match.fg = "${self.theme.base05}"
        c.colors.completion.scrollbar.bg = palette["crust"]
        c.colors.completion.scrollbar.fg = "${self.theme.base04}"
        c.colors.downloads.bar.bg = "${self.theme.base00}"
        c.colors.downloads.error.bg = "${self.theme.base00}"
        c.colors.downloads.start.bg = "${self.theme.base00}"
        c.colors.downloads.stop.bg = "${self.theme.base00}"
        c.colors.downloads.error.fg = palette["red"]
        c.colors.downloads.start.fg = "${self.theme.base0D}"
        c.colors.downloads.stop.fg = "${self.theme.base0B}"
        c.colors.downloads.system.fg = "none"
        c.colors.downloads.system.bg = "none"
        c.colors.hints.bg = "${self.theme.base09}"
        c.colors.hints.fg = "${self.theme.base01}"
        c.hints.border = "1px solid " + "${self.theme.base01}"
        c.colors.hints.match.fg = palette["subtext1"]
        c.colors.keyhint.bg = "${self.theme.base01}"
        c.colors.keyhint.fg = "${self.theme.base05}"
        c.colors.keyhint.suffix.fg = palette["subtext1"]
        c.colors.messages.error.bg = palette["overlay0"]
        c.colors.messages.info.bg = palette["overlay0"]
        c.colors.messages.warning.bg = palette["overlay0"]
        c.colors.messages.error.border = "${self.theme.base01}"
        c.colors.messages.info.border = "${self.theme.base01}"
        c.colors.messages.warning.border = "${self.theme.base01}"
        c.colors.messages.error.fg = palette["red"]
        c.colors.messages.info.fg = "${self.theme.base05}"
        c.colors.messages.warning.fg = "${self.theme.base09}"
        c.colors.prompts.bg = "${self.theme.base01}"
        c.colors.prompts.border = "1px solid " + palette["overlay0"]
        c.colors.prompts.fg = "${self.theme.base05}"
        c.colors.prompts.selected.bg = "${self.theme.base04}"
        c.colors.prompts.selected.fg = "${self.theme.base06}"
        c.colors.statusbar.normal.bg = "${self.theme.base00}"
        c.colors.statusbar.insert.bg = palette["crust"]
        c.colors.statusbar.command.bg = "${self.theme.base00}"
        c.colors.statusbar.caret.bg = "${self.theme.base00}"
        c.colors.statusbar.caret.selection.bg = "${self.theme.base00}"
        c.colors.statusbar.progress.bg = "${self.theme.base00}"
        c.colors.statusbar.passthrough.bg = "${self.theme.base00}"
        c.colors.statusbar.normal.fg = "${self.theme.base05}"
        c.colors.statusbar.insert.fg = "${self.theme.base06}"
        c.colors.statusbar.command.fg = "${self.theme.base05}"
        c.colors.statusbar.passthrough.fg = "${self.theme.base09}"
        c.colors.statusbar.caret.fg = "${self.theme.base09}"
        c.colors.statusbar.caret.selection.fg = "${self.theme.base09}"
        c.colors.statusbar.url.error.fg = palette["red"]
        c.colors.statusbar.url.fg = "${self.theme.base05}"
        c.colors.statusbar.url.hover.fg = palette["sky"]
        c.colors.statusbar.url.success.http.fg = "${self.theme.base0C}"
        c.colors.statusbar.url.success.https.fg = "${self.theme.base0B}"
        c.colors.statusbar.url.warn.fg = "${self.theme.base0A}"
        c.colors.statusbar.private.bg = "${self.theme.base01}"
        c.colors.statusbar.private.fg = palette["subtext1"]
        c.colors.statusbar.command.private.bg = "${self.theme.base00}"
        c.colors.statusbar.command.private.fg = palette["subtext1"]
        c.colors.tabs.bar.bg = palette["crust"]
        c.colors.tabs.even.bg = "${self.theme.base04}"
        c.colors.tabs.odd.bg = "${self.theme.base03}"
        c.colors.tabs.even.fg = palette["overlay2"]
        c.colors.tabs.odd.fg = palette["overlay2"]
        c.colors.tabs.indicator.error = palette["red"]
        ## Color gradient interpolation system for the tab indicator.
        ## Valid values:
        ##	 - rgb: Interpolate in the RGB color system.
        ##	 - hsv: Interpolate in the HSV color system.
        ##	 - hsl: Interpolate in the HSL color system.
        ##	 - none: Don't show a gradient.
        c.colors.tabs.indicator.system = "none"
        c.colors.tabs.selected.even.bg = "${self.theme.base00}"
        c.colors.tabs.selected.odd.bg = "${self.theme.base00}"
        c.colors.tabs.selected.even.fg = "${self.theme.base05}"
        c.colors.tabs.selected.odd.fg = "${self.theme.base05}"
        c.colors.contextmenu.menu.bg = "${self.theme.base00}"
        c.colors.contextmenu.menu.fg = "${self.theme.base05}"
        c.colors.contextmenu.disabled.bg = "${self.theme.base01}"
        c.colors.contextmenu.disabled.fg = palette["overlay0"]
        c.colors.contextmenu.selected.bg = palette["overlay0"]
        c.colors.contextmenu.selected.fg = "${self.theme.base06}"
      '';
    };
  };
}
