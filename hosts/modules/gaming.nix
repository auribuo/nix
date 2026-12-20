{ pkgs, ... }:
{
  programs.steam = {
    enable = true;
    package = pkgs.steamWithMillennium;
    localNetworkGameTransfers.openFirewall = true;
    remotePlay.openFirewall = true;
    extraPackages = with pkgs; [ gamemode ];
  };

  programs.pob-redux.enable = true;
}
