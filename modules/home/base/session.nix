{
  flake.homeModules.session = {
    home.sessionPath = [ "$HOME/.local/bin" ];
    home.sessionVariables = {
      TERMINAL = "kitty";
      BROWSER = "qutebrowser";
      EDITOR = "nvim";

      __GL_SHADER_DISK_CACHE_PATH = "/tmp";
      QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
      CUDA_CACHE_PATH = "$XDG_CACHE_HOME/nv";
      ELINKS_CONFDIR = "$XDG_CONFIG_HOME/elinks";
      INPUTRC = "$XDG_CONFIG_HOME/sh/inputrc";
      MAIL = "$HOME/.local/var/mail";
      PYTHONPYCACHEPREFIX = "$XDG_CACHE_HOME/python";
      PYTHONUSERBASE = "$XDG_DATA_HOME/python";
      SSH_HOME = "$XDG_CONFIG_HOME/ssh";
      STARSHIP_CACHE = "$XDG_CACHE_HOME/starship";
      WINEPREFIX = "$XDG_DATA_HOME/wineprefixes/default";

      _JAVA_AWT_WM_NONREPARENTING = "1";
      _JAVA_OPTIONS = "-Djava.util.prefs.userRoot=\"$XDG_CONFIG_HOME/java\"";
      PASH_DIR = "$XDG_DATA_HOME/passwords";
      AWT_TOOLKIT = "MToolkit wmname LG3D";
      NIXOS_OZONE_WL = "1";
      SUDO_ASKPASS = "$HOME/.local/bin/dmenupass.sh";
      WINIT_X11_SCALE_FACTOR = "1.0";
    };
  };
}
