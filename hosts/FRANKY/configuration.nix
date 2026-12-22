{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../modules/gaming.nix
    ../modules/desktop
    ../modules/jlink.nix
    ../modules/wireguard.nix
  ];

  environment.systemPackages = [ pkgs.sshfs ];

  programs.fuse.userAllowOther = true;

  fileSystems."/mnt/vinci" = {
    device = "aurelio@192.168.178.53:/home/aurelio";
    fsType = "fuse.sshfs";
    options = [
      "noauto"
      "x-systemd.automount"
      "x-systemd.idle-timeout=60"
      "_netdev"
      "allow_other"
      "uid=1000"
      "gid=1000"
      "reconnect"
      "ServerAliveInterval=15"
      "ServerAliveCountMax=3"
      "IdentityFile=/home/aurelio/.ssh/vinci"
    ];
  };

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
    kernel.sysctl = {
      "vm.swappiness" = 180;
      "vm.page-cluster" = 0;
    };
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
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
