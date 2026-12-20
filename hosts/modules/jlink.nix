{ pkgs, ... }:
{
  nixpkgs.config = {
    permittedInsecurePackages = [ "segger-jlink-qt4-970" ];
    segger-jlink.acceptLicense = true;
  };

  environment.systemPackages = [ pkgs.segger-jlink ];

  services.udev.packages = [ pkgs.segger-jlink ];
}
