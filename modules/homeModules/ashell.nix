# modules/homeModules/ashell.nix
#
# User-side ashell desktop/mobile Wayland shell configuration aligned with
# Catppuccin Mocha (pink accent) and Comic Code typography.
{
  self,
  inputs,
  ...
}:
{
  flake.homeModules.ashell = { pkgs, lib, ... }:
    let
      system = pkgs.stdenv.hostPlatform.system;
    in
    {
      imports = [
        inputs.ashell.homeModules.ashell
      ];

      programs.ashell = {
        formFactor = lib.mkDefault "desktop";
        fontFile = lib.mkDefault "${self.packages.${system}.comic-code}/share/fonts/opentype/Comic Code.otf";
        arabicFontFile = lib.mkDefault "${pkgs.noto-fonts}/share/fonts/noto/NotoSansArabic.ttf";

        systemd = {
          enable = lib.mkDefault true;
          restartIfChanged = lib.mkDefault true;
          target = lib.mkDefault "graphical-session.target";
        };

        settings = {
          bar = {
            position = lib.mkDefault "bottom";
            floating = lib.mkDefault false;
            floating_gap = lib.mkDefault 5;
            height = lib.mkDefault 36;
            widget_spacing = lib.mkDefault 4.0;
            inner_padding = lib.mkDefault 4.0;
            auto_hide = lib.mkDefault false;
            auto_hide_delay_ms = lib.mkDefault 250;
            show_on_windows_open = lib.mkDefault true;
            show_seconds = lib.mkDefault true;
            use_24h_clock = lib.mkDefault true;
            show_occupied_workspaces_only = lib.mkDefault true;
            scroll_window_title = lib.mkDefault false;
            show_workspace_index = lib.mkDefault true;
            show_workspace_name = lib.mkDefault false;
            workspace_drag_reorder = lib.mkDefault true;
            scroll_x_behavior = lib.mkDefault "column";
            scroll_y_behavior = lib.mkDefault "workspace";
            audio_wheel_step = lib.mkDefault 0.05;
            left_widgets = lib.mkDefault [
              "launcherButton"
              "workspaceSwitcher"
              "focusedWindow"
            ];
            center_widgets = lib.mkDefault [
              "music"
              "clock"
              "weather"
            ];
            right_widgets = lib.mkDefault [
              "privacy"
              "systemTray"
              "clipboard"
              "notificationButton"
              "battery"
              "controlCenterButton"
              "powerMenuButton"
            ];
          };

          dock = {
            enabled = lib.mkDefault false;
          };

          control_center = {
            widgets = lib.mkDefault [
              "volume_slider"
              "brightness_slider"
              "wifi"
              "bluetooth"
              "audio_output"
              "audio_input"
              "night_mode"
              "dark_mode"
              "media"
            ];
          };

          launcher = {
            view_mode = lib.mkDefault "list";
            compact = lib.mkDefault true;
          };

          weather = {
            enabled = lib.mkDefault true;
            use_fahrenheit = lib.mkDefault false;
            wind_unit = lib.mkDefault "kmh";
            refresh_minutes = lib.mkDefault 180;
          };

          privacy = {
            enabled = lib.mkDefault true;
            show_mic = lib.mkDefault true;
            show_camera = lib.mkDefault true;
            show_screenshare = lib.mkDefault true;
          };

          clipboard = {
            enabled = lib.mkDefault true;
            max_entries = lib.mkDefault 60;
            persist = lib.mkDefault true;
          };

          tray = {
            enabled = lib.mkDefault true;
          };

          osd = {
            enabled = lib.mkDefault true;
            always_show_value = lib.mkDefault true;
            volume = lib.mkDefault true;
            brightness = lib.mkDefault true;
            kbd_brightness = lib.mkDefault true;
            mic_mute = lib.mkDefault true;
            caps_lock = lib.mkDefault true;
            media_playback = lib.mkDefault true;
            audio_output = lib.mkDefault true;
            idle_inhibitor = lib.mkDefault true;
          };

          power_menu = {
            actions = lib.mkDefault [
              "reboot"
              "logout"
              "power-off"
              "lock"
              "suspend"
              "hibernate"
              "restart"
            ];
            default_action = lib.mkDefault "logout";
            confirm = lib.mkDefault true;
            hold_duration_secs = lib.mkDefault 0.5;
          };

          lock_screen = {
            show_power_actions = lib.mkDefault true;
            show_system_icons = lib.mkDefault true;
            show_time = lib.mkDefault true;
            show_date = lib.mkDefault true;
            show_profile_image = lib.mkDefault true;
            show_media_player = lib.mkDefault true;
            notification_mode = lib.mkDefault 2;
            lock_before_suspend = lib.mkDefault true;
            loginctl_lock_integration = lib.mkDefault true;
            fade_to_lock_enabled = lib.mkDefault true;
            fade_to_lock_grace_secs = lib.mkDefault 5.0;
          };

          sounds = {
            enabled = lib.mkDefault true;
            use_system_theme = lib.mkDefault false;
            new_notification = lib.mkDefault true;
            volume_changed = lib.mkDefault true;
            plugged_in = lib.mkDefault true;
          };

          theme = {
            preset = lib.mkDefault "catppuccin-mocha";
            accent = lib.mkDefault "pink";
            scheme = lib.mkDefault "dark";
            corner_radius = lib.mkDefault 0.0;
            font_scale = lib.mkDefault 1.0;
            wallpaper_path = lib.mkDefault "/home/anas/pics/saved pics/wallpapers/catppuccin/wheat.png";
            sync_mode_with_portal = lib.mkDefault true;
          };
        };
      };
    };
}
