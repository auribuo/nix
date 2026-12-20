{ pkgs, config, ... }:
{
  home.packages = with pkgs; [
    zoxide
    eza
  ];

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
  programs.fish = {
    enable = true;

    shellAliases = {
      ls = "eza -bMOl --git";
      activate = "source .venv/bin/activate.fish";
      artemussy = "git commit --allow-empty -am 'Artemis <3' && git push";
      fishconfig = "$EDITOR $HOME/.config/caelestia/user-config.fish";
      zshreload = "source $HOME/.zshrc";
      noe = "nvim -c 'cd ~/nix'";
      oil = "nvim -c Oil";
      py = "python3";
      ovlimitis = "sudo openvpn --config $HOME/.config/limitis.ovpn";
      q = "exit";
      c = "clear";
      po = "sudo systemctl poweroff";
      nrs = "nh os switch";
    };

    shellAbbrs = {
      gd = "git diff";
      ga = "git add .";
      gc = "git commit -am";
      gl = "git log";
      gs = "git status";
      gst = "git stash";
      gsp = "git stash pop";
      gp = "git push";
      gpl = "git pull";
      gsw = "git switch";
      gsm = "git switch main";
      gb = "git branch";
      gbd = "git branch -d";
      gco = "git checkout";
      gsh = "git show";
      vcode = "exec code";
      nmsh = "nmcli connection show --active";
      nmu = "nmcli connection up";
      l = "ls";
      ll = "ls -l";
      la = "ls -a";
      lla = "ls -la";
    };

    functions = {
      mdir = {
        body = ''
          mkdir -p $argv[1]
          cd $argv[1]
        '';
      };
      mark_prompt_start = {
        body = ''
          echo -en "\e]133;A\e\\"
        '';
        onEvent = "fish_prompt";
      };
    };

    interactiveShellInit = builtins.readFile ./fish/init.fish;
  };
  programs.oh-my-posh = {
    enable = true;
    configFile = ./oh-my-posh/config.toml;
  };
}
