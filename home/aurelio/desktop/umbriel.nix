{ config, ... }:
{
  programs.umbriel = {
    enable = true;
    settings = {
      include.optional = {
        files = [ "${config.xdg.configHome}/umbriel/noctalia.toml" ];
      };
      layout = {
        mode = "dwindle";
      };
      general = {
        autostart = [ "noctalia" ];
        show_cheatsheet = false;
        xwayland_xsettings = true;
        xwayland_native_resolution = true;
      };
      input = {
        cursor = {
          theme = "Bibata-Modern-Ice";
          size = 24;
        };
        keyboard = {
          layout = "us,it,de";
          options = "";
        };
        focus = {
          follows_mouse = "sloppy";
        };
        touchpad = {
          tap = true;
          natural_scroll = true;
        };
      };
      output = {
        "DP-3" = {
          mode = "1920x1080@164.995";
          position = [
            0
            0
          ];
          scale = 1;
        };
        "HDMI-A-1" = {
          mode = "1920x1080@74.973";
          position = [
            1920
            0
          ];
          scale = 1;
        };
      };
      appearance = {
        prefer_no_csd = true;
        border_width = 2;
        corner_radius = 10;
        blur = {
          enabled = true;
          optimized = true;
          passes = 2;
          radius = 3;
          noise = 0.02;
          brightness = 0.9;
          contrast = 0.9;
          saturation = 1.1;
        };
      };
      window_rule = [
        {
          blur = true;
          blur_optimized = true;
        }
        {
          match.app_id = "^dev.noctalia.Noctalia$";
          default_floating = true;
        }
        {
          match.app_id = "^[Ss]potify$";
          default_scratchpad = "music";
          default_focused = true;
        }
        {
          match.app_id = "^(discord|vesktop)$";
          default_scratchpad = "chat";
          default_focused = true;
        }

        # TODO: move to sunshine
        {
          match = {
            app_id = "^steam$";
            title = "[Bb]ig [Pp]icture";
          };
          default_output = "sunshine";
          default_fullscreen = true;
        }
        {
          match.app_id = "^steam_app";
          default_output = "sunshine";
        }
      ];
      scratchpad = [
        {
          name = "music";
          spawn_when_empty = "spotify";
          hide_when_empty = true;
          layout.mode = "dwindle";
        }
        {
          name = "chat";
          spawn_when_empty = "vesktop";
          hide_when_empty = true;
          layout.mode = "dwindle";
        }
        {
          name = "sysmon";
          spawn_when_empty = "kitty --class btop btop";
          hide_when_empty = true;
          layout.mode = "dwindle";
        }
        { name = "special"; }
      ];
      keybinds =
        let
          spawn = what: "spawn ${what}";
          noctalia = ipc: spawn "noctalia msg ${ipc}";
        in
        {
          # General
          "Mod+W" = "window-close";
          "Mod+Return" = spawn "kitty";
          "Mod+D" = "scratchpad-toggle chat";
          "Mod+M" = "scratchpad-toggle music";
          "Mod+B" = "spawn firefox";
          "Ctrl+Shift+Escape" = "scratchpad-toggle sysmon";

          "Mod+Space" = "keyboard-layout-next";
          "Mod+Alt+Space" = "overview-toggle";

          # Focusing
          "Mod+Left" = "window-focus-left";
          "Mod+H" = "window-focus-left";
          "Mod+Right" = "window-focus-right";
          "Mod+L" = "window-focus-right";
          "Mod+Up" = "window-focus-up";
          "Mod+K" = "window-focus-up";
          "Mod+Down" = "window-focus-down";
          "Mod+J" = "window-focus-down";

          # Workspaces
          "Mod+1" = "workspace-switch --index 1";
          "Mod+2" = "workspace-switch --index 2";
          "Mod+3" = "workspace-switch --index 3";
          "Mod+4" = "workspace-switch --index 4";
          "Mod+5" = "workspace-switch --index 5";
          "Mod+6" = "workspace-switch --index 6";
          "Mod+7" = "workspace-switch --index 7";
          "Mod+8" = "workspace-switch --index 8";
          "Mod+9" = "workspace-switch --index 9";
          "Mod+Shift+1" = "window-move-to-workspace --index 1";
          "Mod+Shift+2" = "window-move-to-workspace --index 2";
          "Mod+Shift+3" = "window-move-to-workspace --index 3";
          "Mod+Shift+4" = "window-move-to-workspace --index 4";
          "Mod+Shift+5" = "window-move-to-workspace --index 5";
          "Mod+Shift+6" = "window-move-to-workspace --index 6";
          "Mod+Shift+7" = "window-move-to-workspace --index 7";
          "Mod+Shift+8" = "window-move-to-workspace --index 8";
          "Mod+Shift+9" = "window-move-to-workspace --index 9";

          # Window modes
          "Mod+F" = "window-toggle-fullscreen";
          "Mod+Shift+F" = "window-toggle-floating";

          # Noctalia Keybinds
          "Mod" = "spawn noctalia msg panel-toggle launcher";
          "Mod+S" = "spawn noctalia msg panel-toggle control-center";
          "Mod+Comma" = "spawn noctalia msg settings-toggle";
          "Alt+Tab" = "spawn noctalia msg window-switcher hold";
          "Alt+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";
          "Mod+Shift+S" = "spawn noctalia msg screenshot-region";
          "Mod+Ctrl+A" = "spawn noctalia msg annotate";
          "Mod+P" = noctalia "panel-toggle session";
          "Mod+Alt+L" = noctalia "session lock";

          "XF86AudioRaiseVolume" = "spawn noctalia msg volume-up";
          "XF86AudioLowerVolume" = "spawn noctalia msg volume-down";
          "XF86AudioMute" = "spawn noctalia msg volume-mute";
          "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";
          "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";
        };
    };
  };
}
