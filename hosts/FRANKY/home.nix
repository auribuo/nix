{ ... }:
{
  programs.umbriel.settings = {
    output = {
      "HDMI-A-1" = {
        mode = "1920x1080@74.973";
        position = [
          0
          0
        ];
      };
      "eDP-1" = {
        mode = "1920x1080@240.000";
        position = [
          1920
          0
        ];
      };
    };
    events = {
      lid_close = "umbriel msg output-disable eDP-1";
      lid_open = "umbriel msg output-enable eDP-1";
    };
  };
  programs.noctalia.settings.bar.default.end = [ "battery" ];
  # TODO: fixme
  # programs.noctalia.settings.lockscreen_widgets.widget."lockscreen-clock".output = lib.mkForce "HDMI-A-1";
}
