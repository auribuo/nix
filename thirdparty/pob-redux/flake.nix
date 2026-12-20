{
  description = "Path of Building Redux (pob-redux)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      version = "0.9.32";

      src = pkgs.fetchurl {
        url = "https://github.com/pobredux/pob-redux/releases/download/v${version}/PoB.Redux_${version}_amd64.AppImage";
        hash = "sha256:3e479849d7ce24eff4081f7f0710bdfab113d908713afeb7e36f4f559d91b3d0";
      };

      appimageContents = pkgs.appimageTools.extract {
        pname = "pob-redux";
        inherit version src;
      };

      pob-redux = pkgs.appimageTools.wrapType2 {
        pname = "pob-redux";
        inherit version src;

        extraBwrapArgs = [
          "--setenv"
          "WEBKIT_DISABLE_DMABUF_RENDERER"
          "1"
        ];

        extraPkgs =
          pkgs: with pkgs; [
            curl
            fontconfig
            freetype
            glib
            libGL
            libxkbcommon
            openssl
            zlib
          ];

        meta = with pkgs.lib; {
          description = "Path of Building Redux";
          homepage = "https://github.com/pobredux/pob-redux";
          license = licenses.mit;
          platforms = [ "x86_64-linux" ];
          mainProgram = "pob-redux";
        };
      };
    in
    {
      packages.${system} = {
        inherit pob-redux;
        default = pob-redux;
      };

      apps.${system}.default = {
        type = "app";
        program = "${pob-redux}/bin/pob-redux";
      };

      overlays.default = final: prev: {
        pob-redux = self.packages.${prev.system}.pob-redux;
      };

      nixosModules.default =
        {
          config,
          lib,
          pkgs,
          ...
        }:
        let
          cfg = config.programs.pob-redux;
        in
        {
          options.programs.pob-redux = {
            enable = lib.mkEnableOption "Path of Building Redux";
          };

          config = lib.mkIf cfg.enable {
            environment.systemPackages = [
              self.packages.${pkgs.stdenv.hostPlatform.system}.pob-redux
            ];
          };
        };
    };
}
