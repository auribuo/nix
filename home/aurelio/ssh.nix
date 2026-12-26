{ lib, pkgs, ... }:
let
  keys = {
    fsei = {
      fsei = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIL1umPNuenHA8Clb77jkeNLFejg3tuQ3Ov95xMVApl3C aurelio@FERMI";
      gitlab = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ16Aih2QO2ca+otPXmp2kg4uRaEusMm9Q7+StBrXvAK aurelio@FERMI";
      grinch = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJnsJuDsCMo8JJOVcJCTpCtrow7LQSPdo/N3XxIm1Xxp aurelio@FERMI";
    };
    tum = {
      artemis = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKARMogTNEQWrdZlhpqu8CiUM4CXpWTYXJF/EfHM/mCn aurelio@FERMI";
      hpqp = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKg47ogDrtDdDTQ1aOzssrfpnUge6j616lGcpG12WMN+ aurelio@FERMI";
      gitlab = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEbGGFn6QWlcQ/5/x0OdhCBKbfGWvoHoTqXQ1a5lJVHK aurelio@FERMI";
    };
    limitis = {
      sevmon = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID6+AsO8RfPfH9BXsE7PVlggXwl6nUKlSKV0kR4uaUjS aurelio@FERMI";
      git = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOjbGKxfDiliuRpD9Q3n4N0b4n0/dFH7wNeX8dE9+wX9 aurelio@FERMI";
    };
    dpsg = {
      mog-vps = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF76/Bs8GRAU9aZL/UXUJtHqPuueDOEPQaTACxVKmFt6 aurelio@FERMI";
      mog-vps-deploy = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAR7Pa5qHxZXQvHsHuZTB4lJMEGsE7AUedZPmov7Qk0V aurelio@FERMI";
      woedila-vps = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEqLuZJ8UL4E8bshrdLhVkRJNj9hPUDjp3uBkqAlEp/x aurelio@FERMI";
    };
    github = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJhtNVYOCgXNoRpJdvvpNpG5BwbdT54eUkw9+kPHzGl3 aurelio@FERMI";
    gitlab = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHz+dZet4mn77C9LA4WKzOhsEQoyExLMKqvsYUmalMYk aurelio@FERMI";
    gitsign = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKRVAkWpBm6oGWWQmCLPw6/fGI7xjgGA9cT1Rtul1+Mk aurelio@FERMI";
    vinci = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKw1e0cSc39O7Va/KGH2lvXErDeRWDtITkf+5yskC6Eu vinci";
  };

  toHomeFiles =
    prefix: set:
    builtins.listToAttrs (
      lib.collect (x: x ? name && x ? value) (
        lib.mapAttrsRecursive (path: val: {
          name = "${prefix}/${lib.concatStringsSep "/" path}.pub";
          value = {
            text = val;
          };
        }) set
      )
    );
  signingUsers = [
    "48835871+auribuo@users.noreply.github.com"
    "aurelio.buonomo@tum.de"
    "aurelio.buonomo@fs.ei.tum.de"
  ];
  after = lib.hm.dag.entryAfter;
in
{
  home.file = toHomeFiles ".ssh" keys // {
    ".ssh/allowed_signers".text = builtins.concatStringsSep "\n" (
      map (x: "${x} namespaces=\"git\" ${keys.gitsign}") signingUsers
    );
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings =
      let
        mkSshCfg =
          {
            user,
            idFile,
            port ? 22,
            extraAttrs ? { },
          }:
          {
            User = user;
            Preferredauthentications = "publickey";
            IdentityFile = "~/.ssh/${idFile}";
            Port = port;
          }
          // extraAttrs;
      in
      {
        "*" = {
          # AddKeysToAgent = true;
          # IdentitiesOnly = true;
          SetEnv = {
            "TERM" = "xterm-256color";
            "COLORTERM" = "truecolor";
          };
        };

        ### My machines
        "VINCI" = mkSshCfg {
          user = "aurelio";
          idFile = "vinci";
        };

        ### TUM
        "artemis.tum.de" = mkSshCfg {
          user = "go72daj";
          idFile = "tum/artemis";
        };
        "gitlab.lrz.de" = mkSshCfg {
          user = "git";
          idFile = "tum/gitlab";
        };
        "zen4-students.dis.cit.tum.de" = mkSshCfg {
          user = "cry-went-flight";
          idFile = "tum/hpqp";
        };
        "testbed.acn.net.cit.tum.de" = mkSshCfg {
          user = "u68166";
          port = 10022;
          idFile = "tum/gitlab";
        };
        "*.acn" = mkSshCfg {
          user = "root";
          idFile = "tum/gitlab";
          extraAttrs = {
            ForwardAgent = "yes";
            AddKeysToAgent = "yes";
            ProxyJump = "testbed.acn.cit.tum.de";
            StrictHostKeyChecking = "no";
            HostName = "%h.net.cit.tum.de";
          };
        };

        ### FSEI
        "fsei-login" = mkSshCfg {
          user = "auri";
          idFile = "fsei/fsei";
          extraAttrs = {
            HostName = "login.fs.ei.tum.de";
          };
        };

        "fsei-work*" = mkSshCfg {
          user = "auri";
          idFile = "fsei/fsei";
          extraAttrs = {
            ProxyJump = "fsei-login";
            ProxyCommand = "${pkgs.bash}/bin/bash -c 'host=%n; exec ${pkgs.netcat}/bin/nc \"\${host#fsei-}\" %p'";
          };
        };

        "*.fsei.de" = after [ "git.fsei.de" "grinch.fsei.de" ] (mkSshCfg {
          user = "auri";
          idFile = "fsei/fsei";
          extraAttrs = {
            ProxyJump = "fsei-login";
          };
        });

        "*.fs.ei.tum.de" = mkSshCfg {
          user = "auri";
          idFile = "fsei/fsei";
          extraAttrs = {
            ProxyJump = "fsei-login";
          };
        };

        "git.fsei.de" = mkSshCfg {
          user = "git";
          idFile = "fsei/gitlab";
        };

        "grinch.fsei.de" = mkSshCfg {
          user = "auriroot";
          idFile = "fsei/grinch";
        };

        ### MISC
        "gitlab.com" = mkSshCfg {
          user = "git";
          idFile = "gitlab";
        };
        "github.com" = mkSshCfg {
          user = "git";
          idFile = "github";
        };

        ### LIMITIS
        "vsdev.int.zcom.it" = mkSshCfg {
          user = "git";
          idFile = "limitis/git";
        };

        ### DPSG
        "vcs248.zcom.it" = mkSshCfg {
          user = "admabu";
          idFile = "dpsg/woedila-vps";
          port = 22122;
        };
        "mog-vps" = mkSshCfg {
          user = "root";
          idFile = "dpsg/mog-vps";
          extraAttrs = {
            HostName = "v2202610438511541415.powersrv.de";
          };
        };
        "mog-vps-deploy" = mkSshCfg {
          user = "deploy";
          idFile = "dpsg/mog-vps-deploy";
          extraAttrs = {
            HostName = "v2202610438511541415.powersrv.de";
          };
        };
      };
  };
  services.ssh-agent.enable = true;
  programs.git = {
    settings = {
      user.signingkey = "~/.ssh/gitsign.pub";
      gpg.format = "ssh";
      gpg.ssh.allowedSignersFile = "/home/aurelio/.ssh/allowed_signers";
      commit.gpgsign = true;
      tag.gpgsign = true;
    };
  };
}
