{ config, pkgs, ... }:
let
  stream = pkgs.writeShellApplication {
    name = "umbriel-stream";
    runtimeInputs = [
      config.programs.umbriel.package
      pkgs.jq
      pkgs.coreutils
    ];
    text = ''
      set -eu 

      name=sunshine
         
      case "$1" in
        create)
          umbriel output-destroy "$name" >/dev/null 2>&1 || true
          umbriel output-create "$name" \
            "''${SUNSHINE_CLIENT_WIDTH:-1920}x''${SUNSHINE_CLIENT_HEIGHT:-1080}@''${SUNSHINE_CLIENT_FPS:-60}" >/dev/null
          ;;
        remove)
          # Wait up to 5 s for closing windows, so they don't flash onto a real monitor
          i=0
          while [ "$i" -lt 25 ]; do
            left="$(umbriel windows --json |
              jq --arg out "$name:" '[.[] | select(.workspace | startswith($out))] | length')"
            [ "$left" = 0 ] && break
            sleep 0.2
            i=$((i + 1))
          done

          # Move leftover windows to another output, so they don't return next session
          target="$(umbriel workspaces --json |
            jq -r --arg out "$name" '[.[] | select(.output != $out and .active)]
              | (map(select(.focused)) + .) | first | "\(.name)/\(.output)" // empty')"
          for id in $(umbriel windows --json |
            jq -r --arg out "$name:" '.[] | select(.workspace | startswith($out)) | .id'); do
            [ -n "$target" ] || break
            umbriel msg "window-focus:$id"
            umbriel msg "window-move-to-workspace-silent:$target"
          done

          umbriel output-destroy "$name" >/dev/null 2>&1 || true
          ;;
      esac
    '';
  };
in
{
  hardware.uinput.enable = true;
  users.users.aurelio.extraGroups = [ "uinput" ];

  services.sunshine = {
    enable = true;
    openFirewall = true;
    autoStart = true;
    capSysAdmin = false;
    package = pkgs.sunshine.override { cudaSupport = true; };
    settings = {
      capture = "wlr";
      encoder = "nvenc";
      output_name = "sunshine";
      global_prep_cmd = builtins.toJSON [
        {
          do = "${stream}/bin/umbriel-stream create";
          undo = "${stream}/bin/umbriel-stream remove";
        }
      ];
    };
    applications.apps = [
      {
        name = "Desktop";
        image-path = "desktop.png";
      }
      {
        name = "Steam Big Picture";
        detached = [ "/run/current-system/sw/bin/steam steam://open/bigpicture" ];
        prep-cmd = [
          {
            do = "";
            undo = "/run/current-system/sw/bin/steam steam://close/bigpicture";
          }
        ];
        image-path = "steam.png";
      }
    ];
  };
}
