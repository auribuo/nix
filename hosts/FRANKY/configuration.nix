{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../modules/gaming.nix
    ../modules/desktop
    ../modules/jlink.nix
    ../modules/wireguard.nix
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
  };

  networking = {
    wireless.enable = true;
    networkmanager = {
      enable = true;
      plugins = [ pkgs.networkmanager-openvpn ];
    };
    firewall = {
      enable = true;
      allowedTCPPorts = [ ];
      allowedUDPPorts = [ ];
    };
  };

  home-manager.users."aurelio" = import ./home.nix;

  services.openssh = {
    enable = true;
    openFirewall = true;

    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      PubkeyAuthentication = true;
      AllowUsers = [ "aurelio" ];
    };
  };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  hardware.bluetooth.enable = true;

  services.logind.settings.Login = {
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  system.stateVersion = "26.11";
}
