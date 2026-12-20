{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../modules/foundryvtt.nix
    ../modules/postgres.nix
    ../modules/gaming.nix
    ../modules/desktop
    ../modules/jlink.nix
  ];

  home-manager.users."aurelio" = import ./home.nix;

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

  fileSystems."/mnt/games" = {
    device = "/dev/disk/by-uuid/fa45d11e-0c5c-4561-b5c5-29d8271ea2cd";
    fsType = "ext4";
  };

  fileSystems."/mnt/other" = {
    device = "/dev/disk/by-uuid/d091ecf7-d8d6-423f-bf6e-bc4b06055f00";
    fsType = "btrfs";
    options = [ "subvol=@" ];
  };

  fileSystems."/mnt/other/home" = {
    device = "/dev/disk/by-uuid/d091ecf7-d8d6-423f-bf6e-bc4b06055f00";
    fsType = "btrfs";
    options = [ "subvol=@home" ];
  };

  system.stateVersion = "26.11";
}
