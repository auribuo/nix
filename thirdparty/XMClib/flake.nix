{
  description = "Infineon XMC Library";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      supportedSystems = [
        "x86_64-linux"
        "arrch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          xmclib = pkgs.stdenvNoCC.mkDerivation {
            pname = "xmclib";
            version = "local";
            src = ./.;

            dontBuild = true;
            dontConfigure = true;

            installPhase = ''
              runHook preInstall
              mkdir -p $out 
              cp -r ./* $out/ 
              runHook postInstall
            '';
          };
          default = self.packages.${system}.xmclib;
        }
      );

      nixosModules.default = { pkgs, ... }: {
        systemd.tmpfiles.rules = [
          "d /opt 0755 root root -"
          "L+ /opt/XMClib - - - - ${self.packages.${pkgs.stdenv.hostPlatform.system}.xmclib}"
        ];
      };
    };
}
