{ config, ... }:

let
  loginBox = output: {
    inherit output;
    type = "login_box";
    box_height = 196.0;
    box_width = 810.0;
    cx = 960.0;
    cy = 898.0;
    placement_height = 1080.0;
    placement_width = 1920.0;
    rotation = 0.0;
    settings = {
      background_color = "surface_container";
      background_opacity = 0.88;
      background_radius = 12.0;
      center_password_text = false;
      input_opacity = 1.0;
      input_radius = 6.0;
      layout = "regular";
      show_caps_lock = true;
      show_keyboard_layout = true;
      show_login_button = true;
      show_media = true;
      show_media_controls = true;
      show_password_reveal = true;
      show_session_buttons = true;
      show_unlock_hint = true;
      show_weather = true;
    };
  };

  wallpaperDir = "${config.home.homeDirectory}/Pictures/Wallpapers";
  wallpaper = "${wallpaperDir}/frieren.jpg";

  sessionAction = action: shortcut: enabled: variant: {
    inherit
      action
      shortcut
      enabled
      variant
      ;
    countdown_seconds = 0.0;
  };

in
{
  programs.noctalia = {
    enable = true;

    settings = {
      audio.colorize_icons = true;

      bar.default = {
        end = [
          "tray"
          "network"
          "bluetooth"
          "volume"
          "power_profile"
          "keyboard_layout"
          "session"
        ];
        margin_ends = 0;
        padding = 20;
        position = "left";
        radius_bottom_left = 0;
        radius_top_left = 0;
        scale = 1.300000011920929;
        start = [
          "launcher"
          "notifications"
          "workspaces"
        ];
        thickness = 40;
        widget_spacing = 13;
      };

      idle = {
        behavior_order = [
          "lock"
          "screen-off"
          "lock-and-suspend"
        ];
        behavior = {
          lock = {
            action = "lock";
            enabled = true;
            timeout = 600.0;
          };
          "lock-and-suspend" = {
            action = "lock_and_suspend";
            enabled = false;
            timeout = 900.0;
          };
          "screen-off" = {
            action = "screen_off";
            enabled = false;
            timeout = 660.0;
          };
        };
      };

      location.address = "Munich";

      lockscreen = {
        blurred_desktop = true;
        fingerprint = false;
      };

      lockscreen_widgets = {
        enabled = true;
        schema_version = 2;
        widget_order = [
          "lockscreen-login-box@HDMI-A-1"
          "lockscreen-login-box@DP-3"
          "lockscreen-clock"
          "lockscreen-login-box@sunshine"
        ];

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        widget = {
          "lockscreen-login-box@DP-3" = loginBox "DP-3";
          "lockscreen-login-box@HDMI-A-1" = loginBox "HDMI-A-1";
          "lockscreen-login-box@sunshine" = loginBox "sunshine";

          "lockscreen-clock" = {
            type = "clock";
            output = "DP-3";
            box_height = 176.0;
            box_width = 384.0;
            cx = 960.0;
            cy = 644.0;
            placement_height = 1080.0;
            placement_width = 1920.0;
            rotation = 0.0;
            settings = {
              background_opacity = 0.6;
              background_padding = 15;
              shadow = false;
            };
          };
        };
      };

      shell = {
        app_icon_color = "on_surface";
        polkit_agent = true;
        screen_time_colorize_icons = true;
        umbriel_overview_type_to_launch_enabled = true;

        greeter_sync.auto_sync = true;
        launcher.colorize_icons = true;

        session.actions = [
          (sessionAction "lock" "1" true "default")
          (sessionAction "logout" "2" true "default")
          (sessionAction "lock_and_suspend" "3" false "default")
          (sessionAction "reboot" "4" true "default")
          (sessionAction "shutdown" "5" true "destructive")
        ];
      };

      theme = {
        source = "wallpaper";
        wallpaper_scheme = "m3-tonal-spot";
        templates = {
          builtin_ids = [
            "btop"
            "gtk3"
            "gtk4"
            "kcolorscheme"
            "kitty"
            "luciole"
            "umbriel"
          ];
          community_ids = [
            "pywalfox"
            "discord"
            "neovim"
            "steam"
            "thunderbird"
            "zathura"
          ];
        };
      };

      wallpaper = {
        directory = wallpaperDir;
        default.path = wallpaper;
        last.path = wallpaper;
        monitors = {
          "DP-3".path = wallpaper;
          "HDMI-A-1".path = wallpaper;
        };
      };

      widget = {
        clipboard.enabled = false;

        keyboard_layout = {
          capsule = true;
          font_scale = 0.8;
          hide_when_single_layout = true;
          show_glyph = false;
        };

        media.enabled = false;

        network = {
          show_label = false;
          vpn_status = "both";
        };

        notifications.hide_when_no_unread = true;

        tray = {
          capsule = true;
          colorize_icons = true;
          glyph_position = "after";
          match_adjacent_spacing = true;
          peek = true;
        };

        volume.show_label = false;
        wallpaper.enabled = false;

        workspaces = {
          active_pill_size = 1.6;
          style = "focus_hint";
        };
      };
    };
  };

  gtk = {
    gtk3.extraCss = ''@import url("noctalia.css");'';
    gtk4 = {
      theme = null;
      extraCss = ''@import url("noctalia.css");'';
    };
  };
}
