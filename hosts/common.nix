{ pkgs, ... }:
let
  mkSecret =
    {
      path,
      dir ? "/home/aurelio/.ssh",
      secretFile ? "ssh.yaml",
    }:
    {
      owner = "aurelio";
      group = "users";
      mode = "0400";
      path = "${dir}/${path}";
      sopsFile = ../secrets/${secretFile};
    };
in
{
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  time.timeZone = "Europe/Rome";
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    file

    openvpn
    usbutils

    python3
  ];

  security.sudo = {
    enable = true;
    extraRules = [
      {
        commands = [
          {
            command = "/run/current-system/sw/bin/openvpn --config $HOME/.config/limitis.ovpn";
            options = [ "NOPASSWD" ];
          }
        ];
        users = [ "aurelio" ];
      }
    ];
  };

  programs.fish.enable = true;
  users.users."aurelio" = {
    isNormalUser = true;
    description = "Aurelio Buonomo";
    extraGroups = [
      "networkmanager"
      "wheel"
      "foundryvtt"
      "dialout"
    ];
    shell = pkgs.fish;
    useDefaultShell = true;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINCdGYPV9pEk8bverFkUr2FUR3EbfV3yZb9IEDlkL5Lw u0_a282@localhost"
      # "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB3g4+X83xs6VS/NsJDaF/IJTZJGA4zCjpaBzTnH9MwB aurelio@archlinux"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIELSPxBKlD6wCtKAy2GXXTiBMcmydkP99xV0vp2NkHfT aurelio@FERMI"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGbKt84NGwl+BeAJKpgKOv9Amxms5NCi4/8AB235YJTv Auri@MacBook-Air-von-Sebastian.local"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKjP1KiYBz0/xuPt/wBnfO0+4HLNZo2WhDuZQlURkuQW u0_a700@phone"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKw1e0cSc39O7Va/KGH2lvXErDeRWDtITkf+5yskC6Eu vinci" # VINCI
    ];
  };

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/aurelio/nix";
  };

  programs.direnv.enable = true;

  sops = {
    age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

    secrets = {
      "aurelio_ssh_fsei_fsei" = mkSecret { path = "fsei/fsei"; };
      "aurelio_ssh_fsei_gitlab" = mkSecret { path = "fsei/gitlab"; };
      "aurelio_ssh_fsei_grinch" = mkSecret { path = "fsei/grinch"; };
      "aurelio_ssh_tum_artemis" = mkSecret { path = "tum/artemis"; };
      "aurelio_ssh_tum_hpqp" = mkSecret { path = "tum/hpqp"; };
      "aurelio_ssh_tum_gitlab" = mkSecret { path = "tum/gitlab"; };
      "aurelio_ssh_limitis_sevmon" = mkSecret { path = "limitis/sevmon"; };
      "aurelio_ssh_limitis_git" = mkSecret { path = "limitis/git"; };
      "aurelio_ssh_dpsg_mog_vps" = mkSecret { path = "dpsg/mog-vps"; };
      "aurelio_ssh_dpsg_mog_vps_deploy" = mkSecret { path = "dpsg/mog-vps-deploy"; };
      "aurelio_ssh_dpsg_woedila_vps" = mkSecret { path = "dpsg/woedila-vps"; };
      "aurelio_ssh_gitlab" = mkSecret { path = "gitlab"; };
      "aurelio_ssh_github" = mkSecret { path = "github"; };
      "aurelio_ssh_gitsign" = mkSecret { path = "gitsign"; };
      "aurelio_ssh_vinci" = mkSecret { path = "vinci"; };
      "aurelio_ssh_age" = mkSecret { path = "age"; };

      "aurelio_openvpn_limitis" = mkSecret {
        path = "limitis.ovpn";
        dir = "/home/aurelio/.config";
        secretFile = "openvpn.yaml";
      };
    };
  };

  systemd.tmpfiles.rules = [
    "d /home/aurelio/.ssh 0700 aurelio users -"
    "d /home/aurelio/.ssh/fsei 0700 aurelio users -"
    "d /home/aurelio/.ssh/tum 0700 aurelio users -"
    "d /home/aurelio/.ssh/dpsg 0700 aurelio users -"
    "d /home/aurelio/.ssh/limitis 0700 aurelio users -"
  ];
}
