{ pkgs, ... }:
{
  imports = [ ./nvidia.nix ];

  environment.systemPackages = with pkgs; [
    kdePackages.breeze
    kdePackages.breeze.qt5
    kdePackages.breeze-icons
  ];
  services.tuned.enable = true;
  services.upower.enable = true;
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "aurelio" ];
  };
  services.gvfs.enable = true;
  services.gnome.gnome-keyring.enable = true;

  programs.umbriel.enable = true;
  programs.dconf.enable = true;

  programs.qtengine = {
    enable = true;
    config.theme = {
      colorScheme = "/home/aurelio/.local/share/color-schemes/noctalia.colors";
      iconTheme = "breeze-dark";
      style = "breeze";
    };
  };
}
