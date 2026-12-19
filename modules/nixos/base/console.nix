{
  flake.nixosModules.console = { pkgs, ... }: {
    fonts = {
      packages = [
        pkgs.apkgs.comic-code
        pkgs.noto-fonts
        pkgs.noto-fonts-color-emoji
      ];
    };

    console = {
      enable = true;
      packages = with pkgs; [ terminus_font ];
      keyMap = "us";

      colors = [
        "1e1e2e"
        "f38ba8"
        "a6e3a1"
        "f9e2af"
        "89b4fa"
        "f5c2e7"
        "94e2d5"
        "bac2de"
        "585b70"
        "f38ba8"
        "a6e3a1"
        "f9e2af"
        "89b4fa"
        "f5c2e7"
        "94e2d5"
        "a6adc8"
      ];
    };

    services.kmscon = {
      enable = true;

      config = {
        hwaccel = true;
        font-size = "24";
        font-name = "Comic Code";
        palette = "custom";
        palette-black = "30,30,46";
        palette-red = "243,139,168";
        palette-green = "166,227,161";
        palette-yellow = "249,226,175";
        palette-blue = "137,180,250";
        palette-magenta = "245,194,231";
        palette-cyan = "148,226,213";
        palette-light-grey = "186,194,222";
        palette-dark-grey = "88,91,112";
        palette-light-red = "243,139,168";
        palette-light-green = "166,227,161";
        palette-light-yellow = "249,226,175";
        palette-light-blue = "137,180,250";
        palette-light-magenta = "245,194,231";
        palette-light-cyan = "148,226,213";
        palette-white = "166,173,200";
        palette-foreground = "186,194,222";
        palette-background = "30,30,46";
      };
    };
  };
}
