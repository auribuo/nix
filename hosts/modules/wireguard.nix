{ config, ... }:
let
  addresses = {
    FRANKY = [
      "192.168.178.228/24"
      "fd07:2e6b:5643::228/64"
    ];
  };
in
{
  sops.secrets = {
    wg_muc = {
      sopsFile = ../../secrets/${config.networking.hostName}.yaml;
    };
    wg_muc_psk = {
      sopsFile = ../../secrets/${config.networking.hostName}.yaml;
    };
  };

  networking.wg-quick.interfaces.wg0 = {
    address = addresses.${config.networking.hostName};
    dns = [
      "192.168.178.1"
      "fd07:2e6b:5643::ec5:74ff:fed9:f46a"
    ];
    privateKeyFile = config.sops.secrets.wg_muc.path;

    peers = [
      {
        publicKey = "tAyPam7VDVnkh60k8mgcE94dnIh9zOjOSB5uBFLEqB0=";
        endpoint = "yrqwo3i6d79wbvw7.myfritz.net:58114";
        allowedIPs = [
          "192.168.178.0/24"
          "fd02:2e6b:5643::/64"
        ];
        persistentKeepalive = 25;
        presharedKeyFile = config.sops.secrets.wg_muc_psk.path;
      }
    ];

  };

}
