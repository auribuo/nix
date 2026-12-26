{ config, ... }:
{
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
    };
    settings = {
      confirm_os_window_close = 0;
      window_padding_width = 10;
      background_opacity = 0.9;
    };
    shellIntegration.enableFishIntegration = true;
    extraConfig = ''
      include ${config.xdg.configHome}/kitty/themes/noctalia.conf
      set-spacing padding=5
    '';
  };
}
