{
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    inputs.umbriel.homeModules.default
    inputs.noctalia.homeModules.default
    inputs.luciole.homeModules.default

    ./programs
    ./neovim.nix
    ./desktop.nix
    ./gaming.nix
    ./terminal.nix
    ./dev.nix
    ./ssh.nix
  ];
  services.gnome-keyring.enable = true;
  home = {
    username = "aurelio";
    homeDirectory = "/home/aurelio";
    stateVersion = "26.11";
    packages = with pkgs; [
      bitwarden-desktop
      spotify
      inputs.whatly.packages.x86_64-linux.default
      eduvpn-client
      btop
      fractal
      gcr_4
      seahorse
      ripgrep
      ouch
      lf
      httpie

      keepassxc
    ];
    pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
      gtk.enable = true;
    };
    sessionVariables = {
      QT_WAYLAND_DISABLE_WINDOWDECORATION = 1;
      QT_AUTO_SCREEN_SCALE_FACTOR = 1;
      GDK_BACKEND = "wayland,x11";
      QT_QPA_PLATFORM = "wayland;xcb";
      SDL_VIDEODRIVER = "wayland,x11,windows";
      CLUTTER_BACKEND = "wayland";
      ELECTRON_OZONE_PLATFORM_HINT = "auto";
      LIBVA_DRIVER_NAME = "nvidia";
      __GLX_VENDOR_LIBRARY_NAME = "nvidia";
      GBM_BACKEND = "nvidia-drm";
      NVD_BACKEND = "direct";
    };
  };
  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    gtk4 = {
      theme = null;
      extraCss = ''@import url("noctalia.css");'';
    };
    gtk3.extraCss = ''@import url("noctalia.css");'';
  };
}
