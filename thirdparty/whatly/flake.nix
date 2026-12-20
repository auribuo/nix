{
  description = "Whatly, a Qt wrapper for WhatsApp Web";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    whatly-src = {
      url = "git+https://github.com/shakaran/whatly?ref=refs/tags/v7.8.0&submodules=1";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      whatly-src,
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.stdenv.mkDerivation {
        pname = "whatly";
        version = "7.8.0";
        src = whatly-src;

        nativeBuildInputs = with pkgs; [
          cmake
          ninja
          pkg-config
          qt6.qttools
          qt6.wrapQtAppsHook
        ];

        buildInputs = with pkgs; [
          qt6.qtbase
          qt6.qtpositioning
          qt6.qtsvg
          qt6.qtwayland
          qt6.qtwebchannel
          qt6.qtwebengine
          libx11
          libxcb
        ];

        cmakeFlags = [
          "-DQWEBENGINE_CONVERT_DICT=${pkgs.qt6.qtwebengine}/libexec/qwebengine_convert_dict"
        ];

        meta.mainProgram = "whatly";
      };
    };
}
