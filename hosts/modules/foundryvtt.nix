{ ... }:
{
  services.foundryvtt-instances = {
    v14 = {
      enable = true;
      port = 30000;
      openFirewall = true;
      autoStart = false;
      archive = "/var/lib/foundryvtt/archives/foundryvtt-v14.zip";
    };
    v13 = {
      enable = true;
      port = 30002;
      openFirewall = true;
      autoStart = false;
      archive = "/var/lib/foundryvtt/archives/foundryvtt-v13.zip";
    };
    lukas = {
      enable = true;
      port = 30001;
      openFirewall = true;
      autoStart = false;
      archive = "/var/lib/foundryvtt/archives/foundryvtt-v14.zip";
    };
  };
}
